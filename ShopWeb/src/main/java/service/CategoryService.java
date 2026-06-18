package service;

import dao.CategoryDAO;
import entity.Category;
import java.util.List;

public class CategoryService {
    private final CategoryDAO categoryDAO = new CategoryDAO();

    public List<Category> getAllCategories() {
        return categoryDAO.findAll();
    }

    public List<Category> getActiveCategories() {
        return categoryDAO.findActive();
    }

    public Category getCategoryById(Integer id) {
        return categoryDAO.findById(id);
    }

    public void addCategory(Category category) {
        categoryDAO.insert(category);
    }

    public void updateCategory(Category category) {
        categoryDAO.update(category);
    }

    public void deleteCategory(Integer id) {
        categoryDAO.softDelete(id); // Khuyến nghị soft delete (ẩn danh mục) để giữ toàn vẹn dữ liệu đơn hàng cũ
    }
}
