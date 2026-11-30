package com.furniturestore.controller;

import com.furniturestore.dao.ProductDAO;
import com.furniturestore.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.SQLException;
import java.util.Set;

@WebServlet("/admin/product")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,       // 1 MB
        maxFileSize = 20 * 1024 * 1024,        // 20 MB
        maxRequestSize = 25 * 1024 * 1024      // 25 MB
)
public class AdminProductServlet extends HttpServlet {
    private static final Set<String> ALLOWED_EXTENSIONS = Set.of(".jpg", ".jpeg", ".png", ".webp", ".gif");
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        String action = req.getParameter("action");

        try {
            if ("create".equals(action)) {
                handleCreate(req, session);
            } else if ("update".equals(action)) {
                handleUpdate(req, session);
            } else if ("delete".equals(action)) {
                handleDelete(req, session);
            } else {
                session.setAttribute("adminError", "Thao tác không hợp lệ.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("adminError", e.getMessage());
        } catch (SQLException e) {
            session.setAttribute("adminError", "Lỗi cơ sở dữ liệu: " + e.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
    }

    private void handleCreate(HttpServletRequest req, HttpSession session)
            throws IOException, ServletException, SQLException {
        Product product = parseProductFields(req);
        String uploadedImage = saveUploadedImage(req.getPart("imageFile"));
        product.setImage(uploadedImage != null ? uploadedImage : "");

        productDAO.insert(product);
        session.setAttribute("adminSuccess", "Đã thêm sản phẩm \"" + product.getName() + "\" thành công!");
    }

    private void handleUpdate(HttpServletRequest req, HttpSession session)
            throws IOException, ServletException, SQLException {
        int id = parsePositiveInt(req.getParameter("id"), "ID sản phẩm không hợp lệ.");
        Product existing = productDAO.findById(id);
        if (existing == null) {
            throw new IllegalArgumentException("Không tìm thấy sản phẩm cần cập nhật.");
        }

        Product product = parseProductFields(req);
        product.setId(id);

        String uploadedImage = saveUploadedImage(req.getPart("imageFile"));
        product.setImage(uploadedImage != null ? uploadedImage : existing.getImage());

        productDAO.update(product);
        session.setAttribute("adminSuccess", "Đã cập nhật sản phẩm \"" + product.getName() + "\" thành công!");
    }

    private void handleDelete(HttpServletRequest req, HttpSession session) throws SQLException {
        int id = parsePositiveInt(req.getParameter("id"), "ID sản phẩm không hợp lệ.");
        Product existing = productDAO.findById(id);
        if (existing == null) {
            throw new IllegalArgumentException("Sản phẩm không tồn tại hoặc đã bị xóa.");
        }

        productDAO.delete(id);
        session.setAttribute("adminSuccess", "Đã xóa sản phẩm \"" + existing.getName() + "\" thành công!");
    }

    private Product parseProductFields(HttpServletRequest req) {
        String name = trimToEmpty(req.getParameter("name"));
        if (name.isEmpty()) {
            throw new IllegalArgumentException("Tên sản phẩm không được để trống.");
        }

        String priceRaw = trimToEmpty(req.getParameter("price"));
        BigDecimal price;
        try {
            price = new BigDecimal(priceRaw);
            if (price.compareTo(BigDecimal.ZERO) < 0) {
                throw new IllegalArgumentException("Giá bán phải lớn hơn hoặc bằng 0.");
            }
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Giá bán không hợp lệ.");
        }

        int categoryId = parsePositiveInt(req.getParameter("categoryId"), "Danh mục không hợp lệ.");
        String description = trimToEmpty(req.getParameter("description"));

        Product p = new Product();
        p.setName(name);
        p.setPrice(price);
        p.setCategoryId(categoryId);
        p.setDescription(description);
        return p;
    }

    private String saveUploadedImage(Part imagePart) throws IOException {
        if (imagePart == null || imagePart.getSize() == 0) {
            return null;
        }

        String submitted = imagePart.getSubmittedFileName();
        if (submitted == null || submitted.isBlank()) {
            return null;
        }

        String baseName = Paths.get(submitted).getFileName().toString();
        int dotIndex = baseName.lastIndexOf('.');
        String ext = (dotIndex >= 0) ? baseName.substring(dotIndex).toLowerCase() : "";
        if (!ALLOWED_EXTENSIONS.contains(ext)) {
            throw new IllegalArgumentException("Chỉ hỗ trợ tải lên file ảnh (.jpg, .jpeg, .png, .webp, .gif).");
        }

        String safeName = baseName.replaceAll("[^a-zA-Z0-9._-]", "_");
        String fileName = System.currentTimeMillis() + "_" + safeName;

        String uploadRealPath = getServletContext().getRealPath("/assets/images");
        if (uploadRealPath == null) {
            throw new IOException("Không xác định được thư mục lưu ảnh trên server.");
        }

        Path uploadDir = Paths.get(uploadRealPath);
        Files.createDirectories(uploadDir);

        Path targetFile = uploadDir.resolve(fileName);
        try (InputStream in = imagePart.getInputStream()) {
            Files.copy(in, targetFile, StandardCopyOption.REPLACE_EXISTING);
        }

        return fileName;
    }

    private int parsePositiveInt(String raw, String errorMessage) {
        try {
            int val = Integer.parseInt(trimToEmpty(raw));
            if (val <= 0) {
                throw new IllegalArgumentException(errorMessage);
            }
            return val;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException(errorMessage);
        }
    }

    private String trimToEmpty(String s) {
        return s == null ? "" : s.trim();
    }
}
