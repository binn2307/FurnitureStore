package com.furniturestore.controller;

import com.furniturestore.dao.UserDAO;
import com.furniturestore.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !(session.getAttribute("account") instanceof User)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User account = (User) session.getAttribute("account");
        req.setAttribute("profileFullName", account.getFullName());
        req.setAttribute("profileEmail", account.getEmail());

        Object success = session.getAttribute("profileSuccess");
        if (success != null) {
            req.setAttribute("profileSuccess", success);
            session.removeAttribute("profileSuccess");
        }

        req.getRequestDispatcher("/WEB-INF/views/user/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        if (session == null || !(session.getAttribute("account") instanceof User)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User account = (User) session.getAttribute("account");
        String fullName = trimToEmpty(req.getParameter("fullName"));
        String email = trimToEmpty(req.getParameter("email"));
        req.setAttribute("profileFullName", fullName);
        req.setAttribute("profileEmail", email);

        String validationError = validate(fullName, email);
        if (validationError != null) {
            req.setAttribute("profileError", validationError);
            req.getRequestDispatcher("/WEB-INF/views/user/profile.jsp").forward(req, resp);
            return;
        }

        try {
            userDAO.updateProfile(account.getId(), fullName, email);
            account.setFullName(fullName);
            account.setEmail(email);
            session.setAttribute("profileSuccess", "Thông tin cá nhân đã được cập nhật.");
            resp.sendRedirect(req.getContextPath() + "/profile");
        } catch (SQLException e) {
            throw new ServletException("Không thể cập nhật thông tin cá nhân", e);
        }
    }

    private String validate(String fullName, String email) {
        if (fullName.isEmpty() || email.isEmpty()) {
            return "Vui lòng nhập đầy đủ họ tên và email.";
        }
        if (fullName.length() > 100) {
            return "Họ tên không được vượt quá 100 ký tự.";
        }
        if (email.length() > 100 || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            return "Email không hợp lệ hoặc vượt quá 100 ký tự.";
        }
        return null;
    }

    private String trimToEmpty(String value) {
        return value == null ? "" : value.trim();
    }
}
