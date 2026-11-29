package com.furniturestore.controller;

import com.furniturestore.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Mật khẩu xác nhận không khớp!");
            req.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(req, resp);
            return;
        }

        try {
            if (userDAO.existsByUsername(username)) {
                req.setAttribute("error", "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!");
                req.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(req, resp);
                return;
            }

            userDAO.register(username, password, fullName, email);
            req.setAttribute("success", "Đăng ký thành công! Vui lòng đăng nhập.");
            req.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Lỗi đăng ký tài khoản", e);
        }
    }
}