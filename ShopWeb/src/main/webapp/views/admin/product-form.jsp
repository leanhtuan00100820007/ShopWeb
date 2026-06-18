<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty product ? 'Thêm Sản phẩm' : 'Sửa Sản phẩm'} - ShopWeb Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="sidebar.jsp" />

    <div class="main-panel">
        <div class="topbar">
            <div class="topbar-title">${empty product ? 'Tạo Sản Phẩm Mới' : 'Cập Nhật Sản Phẩm'}</div>
            <div class="admin-profile">
                <span>Quản trị viên: <strong>${sessionScope.user.fullName}</strong></span>
                <div class="admin-avatar">A</div>
            </div>
        </div>

        <div class="content-wrapper animated-fade">
            <div style="margin-bottom: 24px;">
                <a href="${pageContext.request.contextPath}/admin/products" style="color: var(--accent-color); text-decoration: none; font-weight: 600;">⬅️ Quay lại danh sách</a>
            </div>

            <div class="admin-form-card" style="max-width: 800px;">
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>

                <form action="${empty product ? pageContext.request.contextPath.concat('/admin/products/create') : pageContext.request.contextPath.concat('/admin/products/edit?id=').concat(product.id)}" method="post">
                    
                    <div class="form-grid">
                        <div class="form-group form-span-2">
                            <label for="name">Tên sản phẩm <span style="color: var(--error-color);">*</span></label>
                            <input type="text" id="name" name="name" required placeholder="Ví dụ: iPhone 15 Pro Max" value="${product.name}">
                        </div>

                        <div class="form-group">
                            <label for="categoryId">Danh mục <span style="color: var(--error-color);">*</span></label>
                            <select id="categoryId" name="categoryId" required>
                                <option value="">-- Chọn danh mục --</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}" ${product.category.id eq cat.id ? 'selected' : ''}>${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="price">Đơn giá (VND) <span style="color: var(--error-color);">*</span></label>
                            <input type="number" id="price" name="price" required min="1" placeholder="Ví dụ: 30000000" value="${product.price}">
                        </div>

                        <div class="form-group">
                            <label for="quantity">Số lượng tồn kho <span style="color: var(--error-color);">*</span></label>
                            <input type="number" id="quantity" name="quantity" required min="0" placeholder="Ví dụ: 50" value="${product.quantity}">
                        </div>

                        <div class="form-group">
                            <label for="image">Tên tệp hình ảnh</label>
                            <input type="text" id="image" name="image" placeholder="Ví dụ: iphone15.jpg (Để trống sẽ dùng ảnh mặc định)" value="${product.image}">
                        </div>

                        <div class="form-group form-span-2">
                            <label for="description">Mô tả sản phẩm</label>
                            <textarea id="description" name="description" rows="5" placeholder="Nhập đặc điểm nổi bật, thông số kỹ thuật...">${product.description}</textarea>
                        </div>

                        <div class="form-group">
                            <label for="status">Trạng thái bán hàng</label>
                            <select id="status" name="status">
                                <option value="true" ${empty product || product.status ? 'selected' : ''}>Mở bán (Hiển thị ngoài shop)</option>
                                <option value="false" ${not empty product && not product.status ? 'selected' : ''}>Tạm ẩn</option>
                            </select>
                        </div>
                    </div>

                    <div style="display: flex; gap: 16px; margin-top: 32px;">
                        <button type="submit" class="btn btn-primary" style="flex-grow: 1; padding: 12px;">
                            ${empty product ? 'Thêm sản phẩm' : 'Lưu thay đổi'}
                        </button>
                        <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-secondary" style="padding: 12px 24px; text-align: center;">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
