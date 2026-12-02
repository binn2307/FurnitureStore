package com.furniturestore.filter;

import com.furniturestore.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthorizationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();
        String path = uri.substring(contextPath.length());

        // 1. Cho phép tải tự do CSS, JS, hình ảnh
        if (path.startsWith("/assets/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("account") : null;

        // 2. Khu vực tài khoản chỉ dành cho USER đã đăng nhập.
        if (path.equals("/user") || path.startsWith("/user/")) {
            if (user == null) {
                response.sendRedirect(contextPath + "/login");
                return;
            }
            if (!"USER".equalsIgnoreCase(user.getRole())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN,
                        "Khu vực này chỉ dành cho tài khoản khách hàng.");
                return;
            }
        }

        // 3. Chặn khu vực chỉ dành cho ADMIN (/admin/*)
        if (path.equals("/admin") || path.startsWith("/admin/")) {
            if (user == null) {
                response.sendRedirect(contextPath + "/login");
                return;
            }
            if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập khu vực quản trị!");
                return;
            }
        }

        // 4. Chặn các trang yêu cầu đăng nhập của khách hàng
        if (isProtectedPath(path)) {
            if (user == null) {
                response.sendRedirect(contextPath + "/login");
                return;
            }
        }

        chain.doFilter(request, response);
    }

    private boolean isProtectedPath(String path) {
        return matchesPath(path, "/cart")
                || matchesPath(path, "/checkout")
                || matchesPath(path, "/profile")
                || matchesPath(path, "/orders");
    }

    private boolean matchesPath(String path, String prefix) {
        return path.equals(prefix) || path.startsWith(prefix + "/");
    }
}