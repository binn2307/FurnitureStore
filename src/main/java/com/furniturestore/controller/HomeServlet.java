package com.furniturestore.controller;

import com.furniturestore.dao.CategoryDAO;
import com.furniturestore.dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("products", productDAO.findAll());
            req.setAttribute("categories", categoryDAO.findAll());
        } catch (SQLException e) {
            throw new ServletException("Unable to load home page data", e);
        }
        req.getRequestDispatcher("/WEB-INF/views/guest/home.jsp").forward(req, resp);
    }
}