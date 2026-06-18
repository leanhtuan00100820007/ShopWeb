<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Sản phẩm - ShopWeb Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
    <jsp:include page="sidebar.jsp" />

    <div class="main-panel">
        <div class="topbar">
            <div class="topbar-title">Quản Lý Sản Phẩm</div>
            <div class="admin-profile">
                <span>Quản trị viên: <strong>${sessionScope.user.fullName}</strong></span>
                <div class="admin-avatar">A</div>
            </div>
        </div>

        <div class="content-wrapper animated-fade">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                <h1 style="font-size: 26px; font-weight: 700;">Danh sách Sản phẩm</h1>
                <a href="${pageContext.request.contextPath}/admin/products/create" class="btn-admin btn-admin-primary">
                    ➕ Thêm sản phẩm mới
                </a>
            </div>

            <div class="admin-table-card">
                <table style="width: 100%; border-collapse: collapse;">
                    <thead>
                        <tr style="border-bottom: 1px solid var(--glass-border); text-align: left;">
                            <th style="padding: 18px 24px;">Hình ảnh</th>
                            <th style="padding: 18px 24px;">Tên sản phẩm</th>
                            <th style="padding: 18px 24px;">Danh mục</th>
                            <th style="padding: 18px 24px;">Đơn giá</th>
                            <th style="padding: 18px 24px;">Tồn kho</th>
                            <th style="padding: 18px 24px;">Trạng thái</th>
                            <th style="padding: 18px 24px; text-align: center;">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="product" items="${products}">
                            <tr style="border-bottom: 1px solid var(--glass-border);">
                                <td style="padding: 12px 24px;">
                                    <img src="${pageContext.request.contextPath}/images/${product.image}" onerror="this.src='https://placehold.co/80x80/1e293b/f8fafc?text=${product.name}';" alt="${product.name}" style="width: 50px; height: 50px; object-fit: cover; border-radius: 8px; border: 1px solid var(--glass-border);">
                                </td>
                                <td style="padding: 18px 24px; font-weight: 600;">${product.name}</td>
                                <td style="padding: 18px 24px; color: var(--accent-color);">${product.category.name}</td>
                                <td style="padding: 18px 24px; font-weight: 600;">
                                    <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0"/> đ
                                </td>
                                <td style="padding: 18px 24px;">${product.quantity}</td>
                                <td style="padding: 18px 24px;">
                                    <c:choose>
                                        <c:when test="${product.status}">
                                            <span class="status-badge status-completed">Đang bán</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-cancelled">Tạm ẩn</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding: 18px 24px; text-align: center;">
                                    <div style="display: flex; justify-content: center; gap: 8px;">
                                        <a href="${pageContext.request.contextPath}/admin/products/edit?id=${product.id}" class="btn-admin btn-admin-secondary" style="padding: 6px 12px; font-size: 13px;">Sửa</a>
                                        <a href="${pageContext.request.contextPath}/admin/products/delete?id=${product.id}" class="btn-admin btn-admin-secondary" style="padding: 6px 12px; font-size: 13px; color: var(--danger); border-color: rgba(239, 68, 68, 0.2);" onclick="return confirm('Bạn có chắc muốn ẩn sản phẩm này?')">Ẩn</a>
                                    </div>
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
