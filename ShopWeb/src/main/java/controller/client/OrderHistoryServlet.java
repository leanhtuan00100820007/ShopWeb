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
import java.util.List;

@WebServlet("/order-history")
public class OrderHistoryServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        List<Order> orders = orderService.getOrdersByUser(user.getId());
        
        request.setAttribute("orders", orders);
        
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
            request.setAttribute("success", "Đơn hàng của bạn đã được đặt thành công!");
        }

        request.getRequestDispatcher("/views/client/order-history.jsp").forward(request, response);
    }
}
