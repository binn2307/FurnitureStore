package com.furniturestore.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.Set;

@WebServlet("/admin/order")
public class AdminOrderServlet extends HttpServlet {
    private static final Set<String> ALLOWED_STATUSES = Set.of(
            "Đang xử lý", "Đang chuẩn bị", "Đang giao", "Hoàn thành", "Đã hủy"
    );

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.sendRedirect(req.getContextPath() + "/admin/dashboard?tab=orders-tab");
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        String action = req.getParameter("action");
        String orderCode = req.getParameter("orderCode");
        String newStatus = req.getParameter("status");

        ServletContext app = getServletContext();
        synchronized (app) {
            List<Map<String, String>> allOrders = (List<Map<String, String>>) app.getAttribute("allOrders");
            if (allOrders == null || orderCode == null || orderCode.isBlank()) {
                session.setAttribute("adminError", "Không tìm thấy đơn hàng.");
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard?tab=orders-tab");
                return;
            }

            if ("status".equals(action)) {
                if (newStatus == null || !ALLOWED_STATUSES.contains(newStatus)) {
                    session.setAttribute("adminError", "Trạng thái đơn hàng không hợp lệ.");
                } else {
                    boolean updated = false;
                    for (Map<String, String> ord : allOrders) {
                        if (orderCode.equals(ord.get("orderCode"))) {
                            ord.put("status", newStatus);
                            updated = true;
                            break;
                        }
                    }
                    if (updated) {
                        session.setAttribute("adminSuccess", "Đã cập nhật trạng thái đơn #" + orderCode + " thành \"" + newStatus + "\".");
                    } else {
                        session.setAttribute("adminError", "Không tìm thấy đơn hàng #" + orderCode + ".");
                    }
                }
            } else if ("delete".equals(action)) {
                boolean removed = allOrders.removeIf(ord -> orderCode.equals(ord.get("orderCode")));
                if (removed) {
                    session.setAttribute("adminSuccess", "Đã xóa đơn hàng #" + orderCode + ".");
                } else {
                    session.setAttribute("adminError", "Không tìm thấy đơn hàng #" + orderCode + ".");
                }
            }
        }

        resp.sendRedirect(req.getContextPath() + "/admin/dashboard?tab=orders-tab");
    }
}
