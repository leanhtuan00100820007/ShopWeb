<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cổng thanh toán giả lập - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body style="display: flex; justify-content: center; align-items: center; min-height: 100vh;">
    <div class="auth-container animated-fade" style="text-align: center; max-width: 500px;">
        <div style="font-size: 64px; margin-bottom: 24px; color: var(--accent-color);">💳</div>
        <h1 style="font-size: 28px; font-weight: 700; margin-bottom: 16px;">Mô phỏng Thanh toán Trực tuyến</h1>
        <p style="color: var(--text-muted); line-height: 1.6; margin-bottom: 32px;">
            Đây là cổng thanh toán giả lập nhằm phục vụ mục đích kiểm thử. 
            Vui lòng nhấn nút phía dưới để xác nhận hoàn tất giao dịch và tạo đơn hàng.
        </p>

        <a href="${pageContext.request.contextPath}/order-history?msg=success" class="btn btn-primary" style="padding: 14px 28px; font-size: 16px; width: 100%; text-align: center; display: block; margin-bottom: 16px;">
            Thanh Toán Thành Công
        </a>
        
        <a href="${pageContext.request.contextPath}/cart" style="color: var(--text-muted); text-decoration: none; font-size: 14px;">
            Hủy giao dịch & Quay lại giỏ hàng
        </a>
    </div>
</body>
</html>
