<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh toán đơn hàng - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .checkout-grid {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 40px;
            margin-top: 40px;
        }
        .summary-card {
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--border-radius);
            padding: 32px;
            height: fit-content;
            backdrop-filter: blur(16px);
        }
        .form-card {
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--border-radius);
            padding: 32px;
            backdrop-filter: blur(16px);
        }
        .summary-item {
            display: flex;
            justify-content: space-between;
            border-bottom: 1px solid var(--glass-border);
            padding: 12px 0;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="main-content">
        <h1 class="section-title">Thanh Toán Đơn Hàng</h1>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <div class="checkout-grid">
            <!-- Left: Delivery Information -->
            <div class="form-card animated-fade">
                <h2 style="font-size: 22px; font-weight: 600; margin-bottom: 24px;">Thông tin nhận hàng</h2>
                <form action="${pageContext.request.contextPath}/checkout" method="post">
                    <div class="form-group">
                        <label for="receiverName">Tên người nhận</label>
                        <input type="text" id="receiverName" name="receiverName" placeholder="Nguyễn Văn A" required value="${empty param.receiverName ? user.fullName : param.receiverName}">
                    </div>

                    <div class="form-group">
                        <label for="receiverPhone">Số điện thoại người nhận</label>
                        <input type="tel" id="receiverPhone" name="receiverPhone" placeholder="09xxxxxxxx" required value="${empty param.receiverPhone ? user.phone : param.receiverPhone}">
                    </div>

                    <div class="form-group">
                        <label for="receiverAddress">Địa chỉ nhận hàng chi tiết</label>
                        <input type="text" id="receiverAddress" name="receiverAddress" placeholder="Số nhà, tên đường, phường/xã, quận/huyện..." required value="${empty param.receiverAddress ? user.address : param.receiverAddress}">
                    </div>

                    <div class="form-group">
                        <label for="paymentMethod">Phương thức thanh toán</label>
                        <select name="paymentMethod" id="paymentMethod" required>
                            <option value="COD">Thanh toán khi nhận hàng (COD)</option>
                            <option value="ONLINE">Thanh toán trực tuyến (Mô phỏng)</option>
                        </select>
                    </div>

                    <button type="submit" class="btn btn-primary" style="width: 100%; padding: 14px; font-size: 16px; margin-top: 10px;">
                        Xác Nhận Đặt Hàng
                    </button>
                </form>
            </div>

            <!-- Right: Order Summary -->
            <div class="summary-card animated-fade" style="animation-delay: 0.1s;">
                <h2 style="font-size: 22px; font-weight: 600; margin-bottom: 24px;">Tóm tắt đơn hàng</h2>
                
                <c:forEach var="item" items="${cartItems}">
                    <div class="summary-item">
                        <span style="max-width: 70%;">${item.productName} <strong>x ${item.quantity}</strong></span>
                        <strong><fmt:formatNumber value="${item.subtotal}" type="number" maxFractionDigits="0"/> đ</strong>
                    </div>
                </c:forEach>

                <div style="display: flex; justify-content: space-between; margin-top: 24px; padding-top: 24px; border-top: 1px solid var(--glass-border);">
                    <span style="font-size: 16px; font-weight: 600;">Tổng thanh toán:</span>
                    <strong style="font-size: 24px; color: var(--accent-color);">
                        <fmt:formatNumber value="${totalAmount}" type="number" maxFractionDigits="0"/> đ
                    </strong>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
