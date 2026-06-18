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

@WebServlet(urlPatterns = {"/home", ""})
public class HomeServlet extends HttpServlet {
    private final CategoryService categoryService = new CategoryService();
    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Category> categories = categoryService.getActiveCategories();
        List<Product> products = productService.getActiveProducts();

        // Lấy danh sách sản phẩm mới nhất (giả sử tối đa 6 sản phẩm đầu tiên)
        List<Product> latestProducts = products.subList(0, Math.min(products.size(), 6));

        request.setAttribute("categories", categories);
        request.setAttribute("latestProducts", latestProducts);
        
        request.getRequestDispatcher("/views/client/home.jsp").forward(request, response);
    }
}
