package controller.admin;

import entity.Category;
import entity.Product;
import service.CategoryService;
import service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
    "/admin/products", 
    "/admin/products/create", 
    "/admin/products/edit", 
    "/admin/products/delete"
})
public class AdminProductServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        List<Category> categories = categoryService.getActiveCategories();
        request.setAttribute("categories", categories);

        if ("/admin/products/create".equals(path)) {
            request.getRequestDispatcher("/views/admin/product-form.jsp").forward(request, response);
            return;
        }

        if ("/admin/products/edit".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                Product product = productService.getProductById(id);
                if (product != null) {
                    request.setAttribute("product", product);
                    request.getRequestDispatcher("/views/admin/product-form.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/products");
            return;
        }

        if ("/admin/products/delete".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                productService.deleteProduct(id);
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/products");
            return;
        }

        // Mặc định: Hiển thị danh sách
        List<Product> products = productService.getAllProducts();
        request.setAttribute("products", products);
        request.getRequestDispatcher("/views/admin/product-list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        
        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity");
        String image = request.getParameter("image");
        String description = request.getParameter("description");
        String categoryIdStr = request.getParameter("categoryId");
        String statusStr = request.getParameter("status");
        boolean status = statusStr != null && (statusStr.equals("1") || statusStr.equals("true"));

        // Validate cơ bản
        if (name == null || name.trim().isEmpty() ||
            priceStr == null || priceStr.trim().isEmpty() ||
            quantityStr == null || quantityStr.trim().isEmpty() ||
            categoryIdStr == null || categoryIdStr.trim().isEmpty()) {
            
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc (Tên, Giá, Số lượng, Danh mục).");
            request.setAttribute("categories", categoryService.getActiveCategories());
            if ("/admin/products/edit".equals(path)) {
                try {
                    Integer id = Integer.parseInt(request.getParameter("id"));
                    request.setAttribute("product", productService.getProductById(id));
                } catch (NumberFormatException ignored) {}
            }
            request.getRequestDispatcher("/views/admin/product-form.jsp").forward(request, response);
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            int quantity = Integer.parseInt(quantityStr);
            int categoryId = Integer.parseInt(categoryIdStr);
            Category category = categoryService.getCategoryById(categoryId);

            if (price <= 0 || quantity < 0) {
                request.setAttribute("error", "Giá phải lớn hơn 0 và số lượng phải từ 0 trở lên.");
                request.setAttribute("categories", categoryService.getActiveCategories());
                request.getRequestDispatcher("/views/admin/product-form.jsp").forward(request, response);
                return;
            }

            if ("/admin/products/create".equals(path)) {
                Product product = new Product();
                product.setName(name.trim());
                product.setPrice(price);
                product.setQuantity(quantity);
                product.setImage(image != null && !image.trim().isEmpty() ? image.trim() : "default.jpg");
                product.setDescription(description);
                product.setCategory(category);
                product.setStatus(status);
                productService.addProduct(product);
                
            } else if ("/admin/products/edit".equals(path)) {
                Integer id = Integer.parseInt(request.getParameter("id"));
                Product product = productService.getProductById(id);
                if (product != null) {
                    product.setName(name.trim());
                    product.setPrice(price);
                    product.setQuantity(quantity);
                    if (image != null && !image.trim().isEmpty()) {
                        product.setImage(image.trim());
                    }
                    product.setDescription(description);
                    product.setCategory(category);
                    product.setStatus(status);
                    productService.updateProduct(product);
                }
            }
            response.sendRedirect(request.getContextPath() + "/admin/products");
        } catch (Exception e) {
            request.setAttribute("error", "Dữ liệu nhập vào không hợp lệ: " + e.getMessage());
            request.setAttribute("categories", categoryService.getActiveCategories());
            request.getRequestDispatcher("/views/admin/product-form.jsp").forward(request, response);
        }
    }
}
