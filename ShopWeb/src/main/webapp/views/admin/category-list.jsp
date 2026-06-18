<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Danh mục - ShopWeb Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
    <jsp:include page="sidebar.jsp" />

    <div class="main-panel">
        <div class="topbar">
            <div class="topbar-title">Quản Lý Danh Mục</div>
            <div class="admin-profile">
                <span>Quản trị viên: <strong>${sessionScope.user.fullName}</strong></span>
                <div class="admin-avatar">A</div>
            </div>
        </div>

        <div class="content-wrapper animated-fade">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                <h1 style="font-size: 26px; font-weight: 700;">Danh sách Danh mục</h1>
                <a href="${pageContext.request.contextPath}/admin/categories/create" class="btn-admin btn-admin-primary">
                    ➕ Thêm danh mục mới
                </a>
            </div>

            <div class="admin-table-card">
                <table style="width: 100%; border-collapse: collapse;">
                    <thead>
                        <tr style="border-bottom: 1px solid var(--glass-border); text-align: left;">
                            <th style="padding: 18px 24px;">ID</th>
                            <th style="padding: 18px 24px;">Tên danh mục</th>
                            <th style="padding: 18px 24px;">Mô tả</th>
                            <th style="padding: 18px 24px;">Trạng thái</th>
                            <th style="padding: 18px 24px; text-align: center;">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="cat" items="${categories}">
                            <tr style="border-bottom: 1px solid var(--glass-border);">
                                <td style="padding: 18px 24px;">#${cat.id}</td>
                                <td style="padding: 18px 24px; font-weight: 600;">${cat.name}</td>
                                <td style="padding: 18px 24px; color: var(--text-muted);">${cat.description}</td>
                                <td style="padding: 18px 24px;">
                                    <c:choose>
                                        <c:when test="${cat.status}">
                                            <span class="status-badge status-completed">Hoạt động</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-cancelled">Tạm ẩn</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding: 18px 24px; text-align: center; display: flex; justify-content: center; gap: 10px;">
                                    <a href="${pageContext.request.contextPath}/admin/categories/edit?id=${cat.id}" class="btn-admin btn-admin-secondary" style="padding: 6px 12px; font-size: 13px;">Sửa</a>
                                    <a href="${pageContext.request.contextPath}/admin/categories/delete?id=${cat.id}" class="btn-admin btn-admin-secondary" style="padding: 6px 12px; font-size: 13px; color: var(--danger); border-color: rgba(239, 68, 68, 0.2);" onclick="return confirm('Bạn có chắc muốn ẩn danh mục này?')">Ẩn</a>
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
