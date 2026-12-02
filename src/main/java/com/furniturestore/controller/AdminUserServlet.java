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

@WebServlet("/admin/user")
public class AdminUserServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.sendRedirect(req.getContextPath() + "/admin/dashboard?tab=users-tab");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        User currentAccount = (User) session.getAttribute("account");
        String action = req.getParameter("action");

        try {
            int userId = Integer.parseInt(req.getParameter("id"));
            if (currentAccount != null && currentAccount.getId() == userId) {
                session.setAttribute("adminError", "Không thể tự thay đổi quyền hoặc xóa tài khoản đang đăng nhập.");
            } else if ("role".equals(action)) {
                String role = req.getParameter("role");
                if (!"ADMIN".equals(role) && !"USER".equals(role)) {
                    session.setAttribute("adminError", "Vai trò không hợp lệ.");
                } else {
                    userDAO.updateRole(userId, role);
                    session.setAttribute("adminSuccess", "Đã cập nhật quyền tài khoản #" + userId + " thành " + role + ".");
                }
            } else if ("delete".equals(action)) {
                userDAO.delete(userId);
                session.setAttribute("adminSuccess", "Đã xóa tài khoản #" + userId + " thành công!");
            } else {
                session.setAttribute("adminError", "Thao tác không hợp lệ.");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("adminError", "ID tài khoản không hợp lệ.");
        } catch (SQLException e) {
            session.setAttribute("adminError", "Lỗi cơ sở dữ liệu: " + e.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/admin/dashboard?tab=users-tab");
    }
}
