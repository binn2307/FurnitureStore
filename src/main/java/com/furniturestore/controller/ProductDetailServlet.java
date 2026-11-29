package com.furniturestore.controller;

import com.furniturestore.dao.ProductDAO;
import com.furniturestore.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/product-detail")
public class ProductDetailServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }

        final int id;
        try {
            id = Integer.parseInt(idParam);
            if (id <= 0) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Mã sản phẩm không hợp lệ.");
            return;
        }

        try {
            Product product = productDAO.findById(id);
            if (product == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "Không tìm thấy sản phẩm.");
                return;
            }
            req.setAttribute("product", product);
        } catch (SQLException e) {
            throw new ServletException("Không thể tải thông tin sản phẩm", e);
        }
        req.getRequestDispatcher("/WEB-INF/views/guest/product-detail.jsp").forward(req, resp);
    }
}