package service;

import dao.ProductDAO;
import dao.ReviewDAO;
import entity.Product;
import entity.Review;
import entity.User;
import java.util.List;

public class ReviewService {
    private final ReviewDAO reviewDAO = new ReviewDAO();
    private final ProductDAO productDAO = new ProductDAO();

    public List<Review> getAllReviews() {
        return reviewDAO.findAll();
    }

    public List<Review> getReviewsByProduct(Integer productId) {
        return reviewDAO.findByProductId(productId);
    }

    public boolean addReview(User user, Integer productId, Integer rating, String content) {
        if (user == null || productId == null || rating == null || rating < 1 || rating > 5) {
            return false;
        }

        Product product = productDAO.findById(productId);
        if (product == null) {
            return false;
        }

        Review review = new Review();
        review.setUser(user);
        review.setProduct(product);
        review.setRating(rating);
        review.setContent(content);
        review.setStatus(true);

        reviewDAO.insert(review);
        return true;
    }

    public void toggleReviewStatus(Integer id) {
        reviewDAO.toggleStatus(id);
    }
}
