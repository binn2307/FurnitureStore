package com.furniturestore.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final DateTimeFormatter TIME_FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/guest/checkout.jsp").forward(req, resp);
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String receiverName = trimToEmpty(req.getParameter("receiverName"));
        String phone = trimToEmpty(req.getParameter("phone"));
        String address = trimToEmpty(req.getParameter("address"));
        String paymentMethod = trimToEmpty(req.getParameter("paymentMethod"));
        String orderSummary = trimToEmpty(req.getParameter("orderSummary"));
        String orderTotal = trimToEmpty(req.getParameter("orderTotal"));

        if (receiverName.isEmpty() || phone.isEmpty() || address.isEmpty()) {
            req.setAttribute("checkoutError", "Vui lòng điền đầy đủ họ tên, số điện thoại và địa chỉ giao hàng.");
            req.getRequestDispatcher("/WEB-INF/views/guest/checkout.jsp").forward(req, resp);
            return;
        }

        String orderCode = "HD" + (System.currentTimeMillis() % 100000);
        String method = paymentMethod.isEmpty() ? "Thanh toán khi nhận hàng (COD)" : paymentMethod;

        HttpSession session = req.getSession();
        List<Map<String, String>> orders = (List<Map<String, String>>) session.getAttribute("myOrders");
        if (orders == null) {
            orders = new ArrayList<>();
        }
        Map<String, String> order = new HashMap<>();
        order.put("orderCode", orderCode);
        order.put("createdAt", LocalDateTime.now().format(TIME_FMT));
        order.put("receiverName", receiverName);
        order.put("phone", phone);
        order.put("address", address);
        order.put("paymentMethod", method);
        order.put("itemsSummary", orderSummary.isEmpty() ? "Sản phẩm nội thất Hearth" : orderSummary);
        order.put("totalDisplay", orderTotal.isEmpty() ? "0 ₫" : orderTotal);
        order.put("status", "Đang xử lý");
        orders.add(0, order);
        session.setAttribute("myOrders", orders);

        ServletContext app = getServletContext();
        synchronized (app) {
            List<Map<String, String>> allOrders = (List<Map<String, String>>) app.getAttribute("allOrders");
            if (allOrders == null) {
                allOrders = new ArrayList<>();
            }
            allOrders.add(0, order);
            app.setAttribute("allOrders", allOrders);
        }

        req.setAttribute("orderSuccess", true);
        req.setAttribute("orderCode", orderCode);
        req.setAttribute("receiverName", receiverName);
        req.setAttribute("phone", phone);
        req.setAttribute("address", address);
        req.setAttribute("paymentMethod", method);
        req.getRequestDispatcher("/WEB-INF/views/guest/checkout.jsp").forward(req, resp);
    }

    private String trimToEmpty(String s) {
        return s == null ? "" : s.trim();
    }
}
