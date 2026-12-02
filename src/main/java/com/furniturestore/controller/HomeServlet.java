package com.furniturestore.controller;

import com.furniturestore.dao.CategoryDAO;
import com.furniturestore.dao.ProductDAO;
import com.furniturestore.model.Category;
import com.furniturestore.model.Product;
import com.furniturestore.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

@WebServlet(urlPatterns = {"/home", "/user/dashboard"})
public class HomeServlet extends HttpServlet {
    private final ProductDAO productDAO = new ProductDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if ("/home".equals(req.getServletPath())) {
            HttpSession session = req.getSession(false);
            if (session != null && session.getAttribute("account") instanceof User user) {
                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
                    return;
                }
                if ("USER".equalsIgnoreCase(user.getRole())) {
                    resp.sendRedirect(req.getContextPath() + "/user/dashboard");
                    return;
                }
            }
        }

        req.setCharacterEncoding("UTF-8");
        String query = req.getParameter("q");
        String keyword = (query != null) ? query.trim() : "";
        String catParam = req.getParameter("cat");
        String requestedCat = (catParam != null) ? catParam.trim() : "";

        try {
            List<Category> categories = categoryDAO.findAll();
            List<Product> products;
            String activeCategorySlug = "all";

            if (!keyword.isEmpty()) {
                products = productDAO.search(keyword);
                activeCategorySlug = resolveCategorySlug(keyword, products, categories);
                req.setAttribute("searchQuery", keyword);
            } else {
                products = productDAO.findAll();
                if (!requestedCat.isEmpty()) {
                    for (Category c : categories) {
                        if (c.getSlug().equalsIgnoreCase(requestedCat)) {
                            activeCategorySlug = c.getSlug();
                            break;
                        }
                    }
                }
            }

            req.setAttribute("products", products);
            req.setAttribute("categories", categories);
            req.setAttribute("activeCategorySlug", activeCategorySlug);
        } catch (SQLException e) {
            throw new ServletException("Unable to load home page data", e);
        }
        String view = "/user/dashboard".equals(req.getServletPath())
                ? "/WEB-INF/views/user/user-dashboard.jsp"
                : "/WEB-INF/views/guest/home.jsp";
        req.getRequestDispatcher(view).forward(req, resp);
    }

    private String resolveCategorySlug(String keyword, List<Product> products, List<Category> categories) {
        String lowerKeyword = keyword.toLowerCase(Locale.ROOT);
        String matchedByName = null;
        int nameMatches = 0;

        for (Category c : categories) {
            if (c.getName() != null && c.getName().toLowerCase(Locale.ROOT).contains(lowerKeyword)) {
                matchedByName = c.getSlug();
                nameMatches++;
            }
        }
        if (nameMatches == 1) {
            return matchedByName;
        }

        Set<String> productSlugs = new HashSet<>();
        for (Product p : products) {
            if (p.getCategorySlug() != null && !p.getCategorySlug().isEmpty()) {
                productSlugs.add(p.getCategorySlug());
            }
        }
        if (productSlugs.size() == 1) {
            return productSlugs.iterator().next();
        }
        return "all";
    }
}
