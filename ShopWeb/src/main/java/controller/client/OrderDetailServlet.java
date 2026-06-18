package controller.client;

import entity.Order;
import entity.User;
import service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/order-detail")
public class OrderDetailServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/order-history");
            return;
        }

        try {
            Integer orderId = Integer.parseInt(idStr);
            Order order = orderService.getOrderById(orderId);
            
            if (order == null) {
                response.sendRedirect(request.getContextPath() + "/order-history");
                return;
            }

            // Bảo mật: Đảm bảo người dùng chỉ xem được đơn hàng của chính họ
            HttpSession session = request.getSession(false);
            User user = (User) session.getAttribute("user");
            
            if (!order.getUser().getId().equals(user.getId()) && !"ADMIN".equalsIgnoreCase(user.getRole().getName())) {
                response.sendRedirect(request.getContextPath() + "/order-history");
                return;
            }

            request.setAttribute("order", order);
            request.getRequestDispatcher("/views/client/order-detail.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/order-history");
        }
    }
}
