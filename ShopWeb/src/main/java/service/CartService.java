package service;

import dto.CartItem;
import entity.Product;
import java.util.Map;

public class CartService {

    // Thêm sản phẩm vào giỏ
    public void addToCart(Map<Integer, CartItem> cart, Product product, int quantity) {
        if (cart == null || product == null) return;
        
        Integer productId = product.getId();
        if (cart.containsKey(productId)) {
            CartItem item = cart.get(productId);
            item.setQuantity(item.getQuantity() + quantity);
        } else {
            CartItem item = new CartItem(
                productId,
                product.getName(),
                product.getImage(),
                product.getPrice(),
                quantity
            );
            cart.put(productId, item);
        }
    }

    // Cập nhật số lượng
    public void updateQuantity(Map<Integer, CartItem> cart, Integer productId, int quantity) {
        if (cart == null || !cart.containsKey(productId)) return;
        
        if (quantity <= 0) {
            cart.remove(productId);
        } else {
            cart.get(productId).setQuantity(quantity);
        }
    }

    // Xóa sản phẩm khỏi giỏ
    public void removeFromCart(Map<Integer, CartItem> cart, Integer productId) {
        if (cart == null) return;
        cart.remove(productId);
    }

    // Tính tổng tiền
    public double getTotalAmount(Map<Integer, CartItem> cart) {
        if (cart == null) return 0.0;
        return cart.values().stream()
                .mapToDouble(CartItem::getSubtotal)
                .sum();
    }
    
    // Tính tổng số lượng mặt hàng
    public int getTotalQuantity(Map<Integer, CartItem> cart) {
        if (cart == null) return 0;
        return cart.values().stream()
                .mapToInt(CartItem::getQuantity)
                .sum();
    }
}
