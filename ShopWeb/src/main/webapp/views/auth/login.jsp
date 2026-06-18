<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-container animated-fade" style="margin-top: 100px;">
        <div class="auth-header">
            <h2>Chào Mừng Trở Lại</h2>
            <p>Đăng nhập để tiếp tục mua sắm</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="email">Địa chỉ Email</label>
                <input type="email" id="email" name="email" placeholder="example@domain.com" required value="${param.email}">
            </div>
            
            <div class="form-group">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required>
            </div>

            <button type="submit" class="btn btn-primary" style="width: 100%; padding: 14px; font-size: 16px;">Đăng Nhập</button>
        </form>

        <div style="text-align: center; margin-top: 24px; font-size: 14px; color: var(--text-muted);">
            Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register" style="color: var(--accent-color); text-decoration: none; font-weight: 600;">Đăng ký ngay</a>
        </div>
        
        <div style="text-align: center; margin-top: 16px; font-size: 14px;">
            <a href="${pageContext.request.contextPath}/home" style="color: var(--text-muted); text-decoration: none;">Quay lại Trang chủ</a>
        </div>
    </div>
</body>
</html>
