<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lịch sử đơn hàng của tôi - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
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
        <h1 class="section-title">Lịch Sử Mua Hàng</h1>

        <c:if test="${not empty success}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <c:choose>
            <c:when test="${empty orders}">
                <div style="text-align: center; padding: 60px 0; background: var(--card-bg); border: 1px solid var(--glass-border); border-radius: var(--border-radius); backdrop-filter: blur(8px);">
                    <h2 style="color: var(--text-muted); margin-bottom: 24px;">Bạn chưa thực hiện đơn hàng nào!</h2>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Mua sắm ngay</a>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="table-container animated-fade">
                    <table>
                        <thead>
                            <tr>
                                <th>Mã đơn</th>
                                <th>Ngày đặt</th>
                                <th>Người nhận</th>
                                <th>Phương thức</th>
                                <th>Trạng thái</th>
                                <th>Tổng tiền</th>
                                <th style="text-align: center;">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr>
                                    <td>#${order.id}</td>
                                    <td><fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>${order.receiverName}</td>
                                    <td>${order.paymentMethod}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${order.status eq 'PENDING'}"><span class="badge badge-pending">Đang xử lý</span></c:when>
                                            <c:when test="${order.status eq 'CONFIRMED'}"><span class="badge badge-confirmed">Đã xác nhận</span></c:when>
                                            <c:when test="${order.status eq 'SHIPPING'}"><span class="badge badge-shipping">Đang giao hàng</span></c:when>
                                            <c:when test="${order.status eq 'COMPLETED'}"><span class="badge badge-completed">Hoàn thành</span></c:when>
                                            <c:otherwise><span class="badge badge-cancelled">Đã hủy</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <strong><fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0"/> đ</strong>
                                    </td>
                                    <td style="text-align: center;">
                                        <a href="${pageContext.request.contextPath}/order-detail?id=${order.id}" class="btn btn-secondary" style="padding: 6px 12px; font-size: 13px; border-radius: 8px;">Chi tiết</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
