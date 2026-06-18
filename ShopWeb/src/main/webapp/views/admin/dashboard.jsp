<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Main Panel -->
    <div class="main-panel">
        <div class="topbar">
            <div class="topbar-title">Dashboard Thống Kê</div>
            <div class="admin-profile">
                <span>Quản trị viên: <strong>${sessionScope.user.fullName}</strong></span>
                <div class="admin-avatar">A</div>
            </div>
        </div>

        <div class="content-wrapper animated-fade">
            <h1 style="font-size: 28px; font-weight: 700; margin-bottom: 24px; letter-spacing: -0.5px;">Tổng Quan Hệ Thống</h1>

            <div class="metrics-grid">
                <!-- Products Metric -->
                <div class="metric-card">
                    <span class="metric-title">Sản Phẩm Đang Bán</span>
                    <span class="metric-value">${totalProducts}</span>
                </div>

                <!-- Orders Metric -->
                <div class="metric-card">
                    <span class="metric-title">Tổng Số Đơn Hàng</span>
                    <span class="metric-value">${totalOrders}</span>
                </div>

                <!-- Users Metric -->
                <div class="metric-card">
                    <span class="metric-title">Tổng Thành Viên</span>
                    <span class="metric-value">${totalUsers}</span>
                </div>

                <!-- Revenue Metric -->
                <div class="metric-card">
                    <span class="metric-title">Doanh Thu Hệ Thống</span>
                    <span class="metric-value" style="color: var(--accent-color);">
                        <fmt:formatNumber value="${totalRevenue}" type="number" maxFractionDigits="0"/> đ
                    </span>
                </div>
            </div>

            <!-- Welcome Panel -->
            <div style="background: var(--card-bg); border: 1px solid var(--glass-border); border-radius: 16px; padding: 40px; text-align: center;">
                <h2 style="margin-bottom: 12px;">Chào mừng quay trở lại trang quản trị!</h2>
                <p style="color: var(--text-muted); max-width: 600px; margin: 0 auto; line-height: 1.6;">
                    Tại đây, bạn có thể dễ dàng quản lý danh mục sản phẩm, theo dõi và cập nhật trạng thái đơn hàng của người dùng, kiểm duyệt đánh giá và khóa/mở tài khoản khách hàng khi cần thiết.
                </p>
            </div>
        </div>
    </div>
</body>
</html>
