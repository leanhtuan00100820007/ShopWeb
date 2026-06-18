package controller.admin;

import entity.Review;
import service.ReviewService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
    "/admin/reviews", 
    "/admin/reviews/toggle-status"
})
public class AdminReviewServlet extends HttpServlet {
    private final ReviewService reviewService = new ReviewService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/reviews/toggle-status".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                reviewService.toggleReviewStatus(id);
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/reviews");
            return;
        }

        // Mặc định: Hiển thị danh sách
        List<Review> reviews = reviewService.getAllReviews();
        request.setAttribute("reviews", reviews);
        request.getRequestDispatcher("/views/admin/review-list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
