<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<header>
    <div class="header-container">
        <a href="${pageContext.request.contextPath}/home" class="logo">ShopWeb</a>
        
        <nav>
            <a href="${pageContext.request.contextPath}/home">Trang chủ</a>
            <a href="${pageContext.request.contextPath}/products">Sản phẩm</a>
            <a href="${pageContext.request.contextPath}/cart" style="position: relative;">
                Giỏ hàng
                <c:if test="${not empty sessionScope.cart}">
                    <span style="background: var(--secondary-gradient); color: white; border-radius: 50%; padding: 2px 6px; font-size: 11px; font-weight: bold; position: absolute; top: -10px; right: -15px;">
                        ${sessionScope.cart.size()}
                    </span>
                </c:if>
            </a>
        </nav>

        <div class="auth-buttons">
            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <span style="margin-right: 12px; font-size: 14px; color: var(--text-muted);">
                        Chào, <strong style="color: var(--text-primary);">${sessionScope.user.fullName}</strong>
                    </span>
                    <a href="${pageContext.request.contextPath}/order-history" class="btn btn-secondary">Đơn hàng của tôi</a>
                    
                    <c:if test="${sessionScope.user.role.name eq 'ADMIN'}">
                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary">Quản trị</a>
                    </c:if>
                    
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">Đăng xuất</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-secondary">Đăng nhập</a>
                    <a href="${pageContext.request.contextPath}/register" class="btn btn-primary">Đăng ký</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</header>
