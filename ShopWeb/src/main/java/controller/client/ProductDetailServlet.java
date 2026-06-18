package controller.client;

import entity.Product;
import entity.Review;
import entity.User;
import service.ProductService;
import service.ReviewService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/product-detail")
public class ProductDetailServlet extends HttpServlet {
    private final ProductService productService = new ProductService();
    private final ReviewService reviewService = new ReviewService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        try {
            Integer id = Integer.parseInt(idStr);
            Product product = productService.getProductById(id);
            if (product == null || !product.getStatus()) {
                response.sendRedirect(request.getContextPath() + "/products");
                return;
            }

            List<Review> reviews = reviewService.getReviewsByProduct(id);

            request.setAttribute("product", product);
            request.setAttribute("reviews", reviews);

            request.getRequestDispatcher("/views/client/product-detail.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/products");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String productIdStr = request.getParameter("productId");
        String ratingStr = request.getParameter("rating");
        String content = request.getParameter("content");

        if (productIdStr != null && ratingStr != null) {
            try {
                Integer productId = Integer.parseInt(productIdStr);
                Integer rating = Integer.parseInt(ratingStr);

                reviewService.addReview(user, productId, rating, content);
                
                response.sendRedirect(request.getContextPath() + "/product-detail?id=" + productId);
                return;
            } catch (NumberFormatException ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/products");
    }
}
