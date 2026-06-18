<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Đơn hàng - ShopWeb Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
    <jsp:include page="sidebar.jsp" />

    <div class="main-panel">
        <div class="topbar">
            <div class="topbar-title">Quản Lý Đơn Hàng</div>
            <div class="admin-profile">
                <span>Quản trị viên: <strong>${sessionScope.user.fullName}</strong></span>
                <div class="admin-avatar">A</div>
            </div>
        </div>

        <div class="content-wrapper animated-fade">
            <h1 style="font-size: 26px; font-weight: 700; margin-bottom: 24px;">Danh sách Đơn hàng</h1>

            <div class="admin-table-card">
                <table style="width: 100%; border-collapse: collapse;">
                    <thead>
                        <tr style="border-bottom: 1px solid var(--glass-border); text-align: left;">
                            <th style="padding: 18px 24px;">Mã đơn</th>
                            <th style="padding: 18px 24px;">Khách hàng</th>
                            <th style="padding: 18px 24px;">Ngày đặt hàng</th>
                            <th style="padding: 18px 24px;">Thanh toán</th>
                            <th style="padding: 18px 24px;">Tổng tiền</th>
                            <th style="padding: 18px 24px;">Trạng thái</th>
                            <th style="padding: 18px 24px; text-align: center;">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr style="border-bottom: 1px solid var(--glass-border);">
                                <td style="padding: 18px 24px;">#${order.id}</td>
                                <td style="padding: 18px 24px;">
                                    <div style="font-weight: 600;">${order.receiverName}</div>
                                    <div style="font-size: 12px; color: var(--text-muted);">${order.user.email}</div>
                                </td>
                                <td style="padding: 18px 24px;"><fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
                                <td style="padding: 18px 24px;">${order.paymentMethod}</td>
                                <td style="padding: 18px 24px; font-weight: 600;">
                                    <fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0"/> đ
                                </td>
                                <td style="padding: 18px 24px;">
                                    <c:choose>
                                        <c:when test="${order.status eq 'PENDING'}"><span class="status-badge status-pending">Đang xử lý</span></c:when>
                                        <c:when test="${order.status eq 'CONFIRMED'}"><span class="status-badge status-confirmed">Đã xác nhận</span></c:when>
                                        <c:when test="${order.status eq 'SHIPPING'}"><span class="status-badge status-shipping">Đang giao</span></c:when>
                                        <c:when test="${order.status eq 'COMPLETED'}"><span class="status-badge status-completed">Hoàn thành</span></c:when>
                                        <c:otherwise><span class="status-badge status-cancelled">Đã hủy</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding: 18px 24px; text-align: center;">
                                    <a href="${pageContext.request.contextPath}/admin/orders/detail?id=${order.id}" class="btn-admin btn-admin-secondary" style="padding: 6px 12px; font-size: 13px;">Chi tiết</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
