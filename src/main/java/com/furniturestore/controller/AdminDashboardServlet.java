package com.furniturestore.controller;

import com.furniturestore.dao.CategoryDAO;
import com.furniturestore.dao.ProductDAO;
import com.furniturestore.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("products", productDAO.findAll());
            req.setAttribute("categories", categoryDAO.findAll());
            req.setAttribute("users", userDAO.findAll());
        } catch (SQLException e) {
            throw new ServletException("Không thể tải dữ liệu trang quản trị", e);
        }

        Object ordersObj = getServletContext().getAttribute("allOrders");
        req.setAttribute("orders", ordersObj != null ? ordersObj : Collections.emptyList());

        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }
}
