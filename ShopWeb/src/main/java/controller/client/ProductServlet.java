package controller.client;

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

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String categoryIdStr = request.getParameter("categoryId");
        String search = request.getParameter("search");
        String minPriceStr = request.getParameter("minPrice");
        String maxPriceStr = request.getParameter("maxPrice");

        List<Product> products;

        if (search != null && !search.trim().isEmpty()) {
            products = productService.searchProducts(search);
        } else if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
            try {
                Integer categoryId = Integer.parseInt(categoryIdStr);
                products = productService.getProductsByCategory(categoryId);
                request.setAttribute("selectedCategoryId", categoryId);
            } catch (NumberFormatException e) {
                products = productService.getActiveProducts();
            }
        } else if ((minPriceStr != null && !minPriceStr.trim().isEmpty()) || 
                   (maxPriceStr != null && !maxPriceStr.trim().isEmpty())) {
            Double minPrice = null;
            Double maxPrice = null;
            try {
                if (minPriceStr != null && !minPriceStr.trim().isEmpty()) {
                    minPrice = Double.parseDouble(minPriceStr);
                }
                if (maxPriceStr != null && !maxPriceStr.trim().isEmpty()) {
                    maxPrice = Double.parseDouble(maxPriceStr);
                }
            } catch (NumberFormatException ignored) {}
            products = productService.getProductsByPriceRange(minPrice, maxPrice);
            request.setAttribute("minPrice", minPriceStr);
            request.setAttribute("maxPrice", maxPriceStr);
        } else {
            products = productService.getActiveProducts();
        }

        List<Category> categories = categoryService.getActiveCategories();
        
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("searchQuery", search);

        request.getRequestDispatcher("/views/client/products.jsp").forward(request, response);
    }
}
