package controller.admin;

import entity.Order;
import service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {
    "/admin/orders", 
    "/admin/orders/detail", 
    "/admin/orders/update-status"
})
public class AdminOrderServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/orders/detail".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                Order order = orderService.getOrderById(id);
                if (order != null) {
                    request.setAttribute("order", order);
                    request.getRequestDispatcher("/views/admin/order-detail.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/admin/orders");
            return;
        }

        // Mặc định: Hiển thị danh sách
        List<Order> orders = orderService.getAllOrders();
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("/views/admin/order-list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/admin/orders/update-status".equals(path)) {
            try {
                Integer id = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");
                
                if (status != null && !status.trim().isEmpty()) {
                    orderService.updateOrderStatus(id, status.trim().toUpperCase());
                }
                
                response.sendRedirect(request.getContextPath() + "/admin/orders/detail?id=" + id);
                return;
            } catch (NumberFormatException ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }
}
