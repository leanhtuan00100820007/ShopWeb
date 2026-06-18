package service;

import dao.ProductDAO;
import entity.Product;
import java.util.List;

public class ProductService {
    private final ProductDAO productDAO = new ProductDAO();

    public List<Product> getAllProducts() {
        return productDAO.findAll();
    }

    public List<Product> getActiveProducts() {
        return productDAO.findActive();
    }

    public Product getProductById(Integer id) {
        return productDAO.findById(id);
    }

    public void addProduct(Product product) {
        productDAO.insert(product);
    }

    public void updateProduct(Product product) {
        productDAO.update(product);
    }

    public void deleteProduct(Integer id) {
        productDAO.softDelete(id); // Ẩn sản phẩm thay vì xóa hoàn toàn khỏi DB
    }

    // Tìm kiếm sản phẩm theo tên
    public List<Product> searchProducts(String query) {
        if (query == null || query.trim().isEmpty()) {
            return productDAO.findActive();
        }
        return productDAO.findByName(query.trim());
    }

    // Lọc theo danh mục
    public List<Product> getProductsByCategory(Integer categoryId) {
        if (categoryId == null) {
            return productDAO.findActive();
        }
        return productDAO.findByCategory(categoryId);
    }

    // Lọc theo khoảng giá
    public List<Product> getProductsByPriceRange(Double minPrice, Double maxPrice) {
        double min = (minPrice != null) ? minPrice : 0.0;
        double max = (maxPrice != null) ? maxPrice : Double.MAX_VALUE;
        return productDAO.findByPriceRange(min, max);
    }
}
