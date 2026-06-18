<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<div class="sidebar">
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="sidebar-brand">ShopWeb Admin</a>
    
    <ul class="sidebar-menu">
        <li class="${pageContext.request.requestURI.contains('dashboard.jsp') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/dashboard">📊 Dashboard</a>
        </li>
        <li class="${pageContext.request.requestURI.contains('category') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/categories">📁 Quản lý Danh mục</a>
        </li>
        <li class="${pageContext.request.requestURI.contains('product') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/products">📦 Quản lý Sản phẩm</a>
        </li>
        <li class="${pageContext.request.requestURI.contains('order') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/orders">📝 Quản lý Đơn hàng</a>
        </li>
        <li class="${pageContext.request.requestURI.contains('user') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/users">👥 Quản lý Người dùng</a>
        </li>
        <li class="${pageContext.request.requestURI.contains('review') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/reviews">💬 Quản lý Bình luận</a>
        </li>
        <li style="margin-top: 40px; border-top: 1px solid var(--glass-border); padding-top: 20px;">
            <a href="${pageContext.request.contextPath}/home">🏠 Quay lại Shop</a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/logout" style="color: var(--danger);">🚪 Đăng xuất</a>
        </li>
    </ul>
</div>
