package controller.client;

import dto.CartItem;
import entity.Product;
import service.CartService;
import service.ProductService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(urlPatterns = {"/cart", "/cart/add", "/cart/update", "/cart/remove", "/cart/clear"})
public class CartServlet extends HttpServlet {
    private final CartService cartService = new CartService();
    private final ProductService productService = new ProductService();

    @SuppressWarnings("unchecked")
    private Map<Integer, CartItem> getCartFromSession(HttpServletRequest request) {
        HttpSession session = request.getSession(true);
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        Map<Integer, CartItem> cart = getCartFromSession(request);

        if ("/cart/clear".equals(path)) {
            cart.clear();
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        if ("/cart/remove".equals(path)) {
            try {
                Integer productId = Integer.parseInt(request.getParameter("productId"));
                cartService.removeFromCart(cart, productId);
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        // Mặc định là hiển thị giỏ hàng
        request.setAttribute("cartItems", cart.values());
        request.setAttribute("totalAmount", cartService.getTotalAmount(cart));
        request.getRequestDispatcher("/views/client/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        Map<Integer, CartItem> cart = getCartFromSession(request);

        if ("/cart/add".equals(path)) {
            try {
                Integer productId = Integer.parseInt(request.getParameter("productId"));
                int quantity = 1;
                String qStr = request.getParameter("quantity");
                if (qStr != null && !qStr.trim().isEmpty()) {
                    quantity = Integer.parseInt(qStr);
                }

                Product product = productService.getProductById(productId);
                if (product != null && product.getStatus()) {
                    cartService.addToCart(cart, product, quantity);
                }
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/cart");
            
        } else if ("/cart/update".equals(path)) {
            try {
                Integer productId = Integer.parseInt(request.getParameter("productId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                cartService.updateQuantity(cart, productId, quantity);
            } catch (NumberFormatException ignored) {}
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}
