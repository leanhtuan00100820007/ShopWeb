package controller.client;

import dto.CartItem;
import entity.User;
import service.CartService;
import service.OrderService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Map;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private final OrderService orderService = new OrderService();
    private final CartService cartService = new CartService();

    @SuppressWarnings("unchecked")
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Map<Integer, CartItem> cart = (session != null) ? (Map<Integer, CartItem>) session.getAttribute("cart") : null;

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        User user = (User) session.getAttribute("user");

        request.setAttribute("cartItems", cart.values());
        request.setAttribute("totalAmount", cartService.getTotalAmount(cart));
        request.setAttribute("user", user);

        request.getRequestDispatcher("/views/client/checkout.jsp").forward(request, response);
    }

    @SuppressWarnings("unchecked")
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        String receiverName = request.getParameter("receiverName");
        String receiverPhone = request.getParameter("receiverPhone");
        String receiverAddress = request.getParameter("receiverAddress");
        String paymentMethod = request.getParameter("paymentMethod");

        if (receiverName == null || receiverName.trim().isEmpty() ||
            receiverPhone == null || receiverPhone.trim().isEmpty() ||
            receiverAddress == null || receiverAddress.trim().isEmpty()) {
            
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin người nhận hàng.");
            request.setAttribute("cartItems", cart.values());
            request.setAttribute("totalAmount", cartService.getTotalAmount(cart));
            request.setAttribute("user", user);
            request.getRequestDispatcher("/views/client/checkout.jsp").forward(request, response);
            return;
        }

        boolean success = orderService.createOrder(user, cart, receiverName.trim(), receiverPhone.trim(), receiverAddress.trim(), paymentMethod);

        if (success) {
            cart.clear(); // Xóa sạch giỏ hàng sau khi đặt thành công
            session.setAttribute("cart", cart);
            
            if ("ONLINE".equalsIgnoreCase(paymentMethod)) {
                // Chuyển sang trang mô phỏng thanh toán online
                response.sendRedirect(request.getContextPath() + "/views/client/payment-mock.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/order-history?msg=success");
            }
        } else {
            request.setAttribute("error", "Đặt hàng thất bại. Sản phẩm trong giỏ có thể đã hết hàng.");
            request.setAttribute("cartItems", cart.values());
            request.setAttribute("totalAmount", cartService.getTotalAmount(cart));
            request.setAttribute("user", user);
            request.getRequestDispatcher("/views/client/checkout.jsp").forward(request, response);
        }
    }
}
