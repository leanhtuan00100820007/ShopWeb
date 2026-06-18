package service;

import dao.OrderDAO;
import dao.ProductDAO;
import dao.UserDAO;
import entity.Order;
import java.util.List;

public class AdminService {
    private final ProductDAO productDAO = new ProductDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();

    // Lấy tổng số sản phẩm active
    public long getTotalProducts() {
        return productDAO.findActive().size();
    }

    // Lấy tổng số đơn hàng
    public long getTotalOrders() {
        return orderDAO.findAll().size();
    }

    // Lấy tổng số người dùng
    public long getTotalUsers() {
        return userDAO.findAll().size();
    }

    // Tính tổng doanh thu từ các đơn hàng thành công (hoặc tất cả các đơn không bị hủy)
    public double getTotalRevenue() {
        List<Order> orders = orderDAO.findAll();
        return orders.stream()
                .filter(o -> "COMPLETED".equalsIgnoreCase(o.getStatus()) || "SHIPPING".equalsIgnoreCase(o.getStatus()) || "CONFIRMED".equalsIgnoreCase(o.getStatus()))
                .mapToDouble(Order::getTotalAmount)
                .sum();
    }
}
