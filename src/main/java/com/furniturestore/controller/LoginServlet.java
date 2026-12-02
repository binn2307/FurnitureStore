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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("account") != null) {
            User currentUser = (User) session.getAttribute("account");
            if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } else {
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
            }
            return;
        }
        HttpSession newSession = req.getSession(false);
        if (newSession != null) {
            Object success = newSession.getAttribute("success");
            if (success != null) {
                req.setAttribute("success", success);
                newSession.removeAttribute("success");
            }
        }
        req.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        if (username == null || username.trim().isEmpty()
                || password == null || password.isEmpty()) {
            req.setAttribute("error", "Vui lòng nhập tên đăng nhập và mật khẩu!");
            req.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(req, resp);
            return;
        }
        username = username.trim();

        try {
            User user = userDAO.login(username, password);
            if (user != null) {
                HttpSession oldSession = req.getSession(false);
                if (oldSession != null) {
                    oldSession.invalidate();
                }
                HttpSession session = req.getSession(true);
                session.setAttribute("account", user);

                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/user/dashboard");
                }
            } else {
                req.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không chính xác!");
                req.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException("Lỗi truy vấn đăng nhập", e);
        }
    }
}