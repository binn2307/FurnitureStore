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
        String username = trim(req.getParameter("username"));
        String fullName = trim(req.getParameter("fullName"));
        String email = trim(req.getParameter("email"));
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        if (isBlank(username) || isBlank(fullName) || isBlank(email)
                || isBlank(password) || isBlank(confirmPassword)) {
            forwardWithError(req, resp, "Vui lòng nhập đầy đủ thông tin!");
            return;
        }
        if (username.length() < 3 || username.length() > 50) {
            forwardWithError(req, resp, "Tên đăng nhập phải từ 3 đến 50 ký tự!");
            return;
        }
        if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            forwardWithError(req, resp, "Email không đúng định dạng!");
            return;
        }
        if (password.length() < 6) {
            forwardWithError(req, resp, "Mật khẩu phải có ít nhất 6 ký tự!");
            return;
        }
        if (!password.equals(confirmPassword)) {
            forwardWithError(req, resp, "Mật khẩu xác nhận không khớp!");
            return;
        }

        try {
            if (userDAO.existsByUsername(username)) {
                forwardWithError(req, resp, "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác!");
                return;
            }

            userDAO.register(username, password, fullName, email);
            req.getSession().setAttribute("success",
                    "Đăng ký thành công! Vui lòng đăng nhập.");
            resp.sendRedirect(req.getContextPath() + "/login");
        } catch (SQLException e) {
            throw new ServletException("Lỗi đăng ký tài khoản", e);
        }
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    private void forwardWithError(HttpServletRequest req, HttpServletResponse resp, String message)
            throws ServletException, IOException {
        req.setAttribute("error", message);
        req.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(req, resp);
    }
}