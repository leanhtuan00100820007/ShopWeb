<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty category ? 'Thêm Danh mục' : 'Sửa Danh mục'} - ShopWeb Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="sidebar.jsp" />

    <div class="main-panel">
        <div class="topbar">
            <div class="topbar-title">${empty category ? 'Tạo Danh Mục Mới' : 'Cập Nhật Danh Mục'}</div>
            <div class="admin-profile">
                <span>Quản trị viên: <strong>${sessionScope.user.fullName}</strong></span>
                <div class="admin-avatar">A</div>
            </div>
        </div>

        <div class="content-wrapper animated-fade">
            <div style="margin-bottom: 24px;">
                <a href="${pageContext.request.contextPath}/admin/categories" style="color: var(--accent-color); text-decoration: none; font-weight: 600;">⬅️ Quay lại danh sách</a>
            </div>

            <div class="admin-form-card">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>

                <form action="${empty category ? pageContext.request.contextPath.concat('/admin/categories/create') : pageContext.request.contextPath.concat('/admin/categories/edit?id=').concat(category.id)}" method="post">
                    <div class="form-group">
                        <label for="name">Tên danh mục <span style="color: var(--error-color);">*</span></label>
                        <input type="text" id="name" name="name" required placeholder="Ví dụ: Thiết bị thông minh" value="${category.name}">
                    </div>

                    <div class="form-group">
                        <label for="description">Mô tả danh mục</label>
                        <textarea id="description" name="description" rows="4" placeholder="Nhập một vài mô tả cho danh mục...">${category.description}</textarea>
                    </div>

                    <div class="form-group">
                        <label for="status">Trạng thái hoạt động</label>
                        <select id="status" name="status">
                            <option value="true" ${empty category || category.status ? 'selected' : ''}>Kích hoạt (Hiển thị ngoài shop)</option>
                            <option value="false" ${not empty category && not category.status ? 'selected' : ''}>Tạm ẩn (Ẩn khỏi shop)</option>
                        </select>
                    </div>

                    <div style="display: flex; gap: 16px; margin-top: 32px;">
                        <button type="submit" class="btn btn-primary" style="flex-grow: 1; padding: 12px;">
                            ${empty category ? 'Tạo danh mục' : 'Lưu thay đổi'}
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-secondary" style="padding: 12px 24px; text-align: center;">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
