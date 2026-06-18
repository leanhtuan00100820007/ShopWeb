package controller.admin;

import entity.Category;
import service.CategoryService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
    "/admin/categories", 
    "/admin/categories/create", 
    "/admin/categories/edit", 
    "/admin/categories/delete"
})
public class AdminCategoryServlet extends HttpServlet {
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/categories/create".equals(path)) {
            request.getRequestDispatcher("/views/admin/category-form.jsp").forward(request, response);
            return;
        }

        if ("/admin/categories/edit".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                Category category = categoryService.getCategoryById(id);
                if (category != null) {
                    request.setAttribute("category", category);
                    request.getRequestDispatcher("/views/admin/category-form.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            return;
        }

        if ("/admin/categories/delete".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                categoryService.deleteCategory(id);
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            return;
        }

        // Mặc định: Hiển thị danh sách
        List<Category> categories = categoryService.getAllCategories();
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/views/admin/category-list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String statusStr = request.getParameter("status");
        boolean status = statusStr != null && (statusStr.equals("1") || statusStr.equals("true"));

        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "Tên danh mục không được để trống.");
            if ("/admin/categories/edit".equals(path)) {
                try {
                    Integer id = Integer.parseInt(request.getParameter("id"));
                    request.setAttribute("category", categoryService.getCategoryById(id));
                } catch (NumberFormatException ignored) {}
            }
            request.getRequestDispatcher("/views/admin/category-form.jsp").forward(request, response);
            return;
        }

        if ("/admin/categories/create".equals(path)) {
            Category cat = new Category();
            cat.setName(name.trim());
            cat.setDescription(description);
            cat.setStatus(status);
            categoryService.addCategory(cat);
            response.sendRedirect(request.getContextPath() + "/admin/categories");
            
        } else if ("/admin/categories/edit".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                Category cat = categoryService.getCategoryById(id);
                if (cat != null) {
                    cat.setName(name.trim());
                    cat.setDescription(description);
                    cat.setStatus(status);
                    categoryService.updateCategory(cat);
                }
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/categories");
        }
    }
}
