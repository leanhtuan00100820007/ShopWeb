<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-container animated-fade" style="margin-top: 50px; max-width: 500px;">
        <div class="auth-header">
            <h2>Tạo Tài Khoản</h2>
            <p>Đăng ký thành viên để nhận nhiều ưu đãi</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-group">
                <label for="fullName">Họ và Tên</label>
                <input type="text" id="fullName" name="fullName" placeholder="Nguyễn Văn A" required value="${param.fullName}">
            </div>

            <div class="form-group">
                <label for="email">Địa chỉ Email</label>
                <input type="email" id="email" name="email" placeholder="example@domain.com" required value="${param.email}">
            </div>
            
            <div class="form-group">
                <label for="password">Mật khẩu (Tối thiểu 6 ký tự)</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required>
            </div>

            <div class="form-group">
                <label for="phone">Số điện thoại</label>
                <input type="tel" id="phone" name="phone" placeholder="09xxxxxxxx" value="${param.phone}">
            </div>

            <div class="form-group">
                <label for="address">Địa chỉ nhận hàng</label>
                <input type="text" id="address" name="address" placeholder="Số nhà, tên đường, quận/huyện..." value="${param.address}">
            </div>

            <button type="submit" class="btn btn-primary" style="width: 100%; padding: 14px; font-size: 16px; margin-top: 10px;">Đăng Ký</button>
        </form>

        <div style="text-align: center; margin-top: 24px; font-size: 14px; color: var(--text-muted);">
            Đã có tài khoản? <a href="${pageContext.request.contextPath}/login" style="color: var(--accent-color); text-decoration: none; font-weight: 600;">Đăng nhập</a>
        </div>
        
        <div style="text-align: center; margin-top: 16px; font-size: 14px;">
            <a href="${pageContext.request.contextPath}/home" style="color: var(--text-muted); text-decoration: none;">Quay lại Trang chủ</a>
        </div>
    </div>
</body>
</html>
