<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết đơn hàng #${order.id} - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .grid-detail {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 40px;
            margin-top: 40px;
        }
        .card-detail {
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--border-radius);
            padding: 32px;
            backdrop-filter: blur(16px);
        }
        .badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }
        .badge-pending { background: rgba(245, 158, 11, 0.15); color: #fbbf24; border: 1px solid rgba(245, 158, 11, 0.3); }
        .badge-confirmed { background: rgba(59, 130, 246, 0.15); color: #60a5fa; border: 1px solid rgba(59, 130, 246, 0.3); }
        .badge-shipping { background: rgba(56, 189, 248, 0.15); color: #38bdf8; border: 1px solid rgba(56, 189, 248, 0.3); }
        .badge-completed { background: rgba(16, 185, 129, 0.15); color: #34d399; border: 1px solid rgba(16, 185, 129, 0.3); }
        .badge-cancelled { background: rgba(239, 68, 68, 0.15); color: #f87171; border: 1px solid rgba(239, 68, 68, 0.3); }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="main-content">
        <div style="display: flex; justify-content: space-between; align-items: center;">
            <h1 class="section-title">Chi Tiết Đơn Hàng #${order.id}</h1>
            <a href="${pageContext.request.contextPath}/order-history" style="color: var(--accent-color); text-decoration: none; font-weight: 600;">Quay lại danh sách</a>
        </div>

        <div class="grid-detail">
            <!-- Left: Ordered Products -->
            <div class="card-detail animated-fade">
                <h2 style="font-size: 20px; font-weight: 600; margin-bottom: 24px;">Sản phẩm đã đặt</h2>
                
                <div class="table-container" style="border: none; background: transparent;">
                    <table style="width: 100%;">
                        <thead>
                            <tr>
                                <th>Sản phẩm</th>
                                <th>Đơn giá</th>
                                <th style="text-align: center;">Số lượng</th>
                                <th>Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="detail" items="${order.orderDetails}">
                                <tr>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 12px;">
                                            <img src="${pageContext.request.contextPath}/images/${detail.product.image}" onerror="this.src='https://placehold.co/80x80/1e293b/f8fafc?text=${detail.product.name}';" alt="${detail.product.name}" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid var(--glass-border);">
                                            <span>${detail.product.name}</span>
                                        </div>
                                    </td>
                                    <td><fmt:formatNumber value="${detail.price}" type="number" maxFractionDigits="0"/> đ</td>
                                    <td style="text-align: center;">${detail.quantity}</td>
                                    <td><strong><fmt:formatNumber value="${detail.subtotal}" type="number" maxFractionDigits="0"/> đ</strong></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div style="display: flex; justify-content: space-between; margin-top: 24px; padding-top: 24px; border-top: 1px solid var(--glass-border);">
                    <span style="font-size: 16px; font-weight: 600;">Tổng số tiền thanh toán:</span>
                    <strong style="font-size: 24px; color: var(--accent-color);">
                        <fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0"/> đ
                    </strong>
                </div>
            </div>

            <!-- Right: Delivery Details -->
            <div class="card-detail animated-fade" style="animation-delay: 0.1s;">
                <h2 style="font-size: 20px; font-weight: 600; margin-bottom: 24px;">Thông tin giao hàng</h2>
                
                <div style="display: flex; flex-direction: column; gap: 18px;">
                    <div>
                        <span style="color: var(--text-muted); font-size: 13px; text-transform: uppercase;">Người nhận hàng</span>
                        <p style="font-size: 16px; font-weight: 600; margin-top: 4px;">${order.receiverName}</p>
                    </div>

                    <div>
                        <span style="color: var(--text-muted); font-size: 13px; text-transform: uppercase;">Số điện thoại</span>
                        <p style="font-size: 16px; font-weight: 600; margin-top: 4px;">${order.receiverPhone}</p>
                    </div>

                    <div>
                        <span style="color: var(--text-muted); font-size: 13px; text-transform: uppercase;">Địa chỉ giao hàng</span>
                        <p style="font-size: 16px; font-weight: 600; margin-top: 4px; line-height: 1.4;">${order.receiverAddress}</p>
                    </div>

                    <div>
                        <span style="color: var(--text-muted); font-size: 13px; text-transform: uppercase;">Phương thức thanh toán</span>
                        <p style="font-size: 16px; font-weight: 600; margin-top: 4px;">${order.paymentMethod}</p>
                    </div>

                    <div>
                        <span style="color: var(--text-muted); font-size: 13px; text-transform: uppercase;">Trạng thái đơn hàng</span>
                        <div style="margin-top: 6px;">
                            <c:choose>
                                <c:when test="${order.status eq 'PENDING'}"><span class="badge badge-pending">Đang xử lý</span></c:when>
                                <c:when test="${order.status eq 'CONFIRMED'}"><span class="badge badge-confirmed">Đã xác nhận</span></c:when>
                                <c:when test="${order.status eq 'SHIPPING'}"><span class="badge badge-shipping">Đang giao hàng</span></c:when>
                                <c:when test="${order.status eq 'COMPLETED'}"><span class="badge badge-completed">Hoàn thành</span></c:when>
                                <c:otherwise><span class="badge badge-cancelled">Đã hủy</span></c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
