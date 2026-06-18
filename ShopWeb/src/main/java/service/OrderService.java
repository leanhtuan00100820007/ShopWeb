package service;

import dao.OrderDAO;
import dao.OrderDetailDAO;
import dao.ProductDAO;
import dto.CartItem;
import entity.Order;
import entity.OrderDetail;
import entity.Product;
import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import util.JpaUtil;
import java.util.List;
import java.util.Map;

public class OrderService {
    private final OrderDAO orderDAO = new OrderDAO();
    private final OrderDetailDAO orderDetailDAO = new OrderDetailDAO();
    private final ProductDAO productDAO = new ProductDAO();

    public List<Order> getAllOrders() {
        return orderDAO.findAll();
    }

    public Order getOrderById(Integer id) {
        return orderDAO.findById(id);
    }

    public List<Order> getOrdersByUser(Integer userId) {
        return orderDAO.findByUser(userId);
    }

    // Xử lý tạo đơn hàng trong Transaction nguyên tử
    public boolean createOrder(User user, Map<Integer, CartItem> cart, 
                               String receiverName, String receiverPhone, String receiverAddress, 
                               String paymentMethod) {
        if (cart == null || cart.isEmpty() || user == null) {
            return false;
        }

        EntityManager em = JpaUtil.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();

            // 1. Tạo bản ghi Order
            Order order = new Order();
            // Lấy lại thực thể User trong EntityManager hiện tại để tránh lỗi Detached Entity
            User managedUser = em.find(User.class, user.getId());
            order.setUser(managedUser);
            order.setReceiverName(receiverName);
            order.setReceiverPhone(receiverPhone);
            order.setReceiverAddress(receiverAddress);
            order.setPaymentMethod(paymentMethod);
            order.setStatus("PENDING");
            
            // Tính tổng tiền
            double total = cart.values().stream().mapToDouble(CartItem::getSubtotal).sum();
            order.setTotalAmount(total);

            em.persist(order); // Lưu order để sinh ID

            // 2. Tạo các bản ghi OrderDetail & cập nhật tồn kho
            for (CartItem item : cart.values()) {
                Product product = em.find(Product.class, item.getProductId());
                if (product == null) {
                    throw new RuntimeException("Sản phẩm không tồn tại: ID " + item.getProductId());
                }
                
                // Kiểm tra tồn kho
                if (product.getQuantity() < item.getQuantity()) {
                    throw new RuntimeException("Sản phẩm " + product.getName() + " không đủ tồn kho.");
                }

                // Cập nhật tồn kho sản phẩm
                product.setQuantity(product.getQuantity() - item.getQuantity());
                em.merge(product);

                // Tạo chi tiết đơn hàng
                OrderDetail detail = new OrderDetail();
                detail.setOrder(order);
                detail.setProduct(product);
                detail.setQuantity(item.getQuantity());
                detail.setPrice(item.getPrice());
                detail.setSubtotal(item.getSubtotal());

                em.persist(detail);
            }

            trans.commit();
            return true;
        } catch (Exception e) {
            if (trans.isActive()) {
                trans.rollback();
            }
            e.printStackTrace();
            return false;
        } finally {
            em.close();
        }
    }

    // Cập nhật trạng thái đơn hàng (cho Admin)
    public void updateOrderStatus(Integer orderId, String newStatus) {
        Order order = orderDAO.findById(orderId);
        if (order != null) {
            order.setStatus(newStatus);
            orderDAO.update(order);
        }
    }
}
