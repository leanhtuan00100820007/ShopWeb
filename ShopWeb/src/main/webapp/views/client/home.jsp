<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Header -->
    <jsp:include page="header.jsp" />

    <!-- Hero Banner -->
    <section class="hero">
        <div class="animated-fade">
            <h1>Trải Nghiệm Mua Sắm Đẳng Cấp</h1>
            <p>Khám phá bộ sưu tập công nghệ mới nhất từ điện thoại, laptop đến các phụ kiện thời thượng với giá ưu đãi tốt nhất.</p>
            <a href="${pageContext.request.contextPath}/products" class="btn btn-primary" style="padding: 14px 28px; font-size: 16px;">Mua Sắm Ngay</a>
        </div>
    </section>

    <!-- Main Content -->
    <main class="main-content">
        <!-- Categories Section -->
        <section>
            <h2 class="section-title">Danh Mục Sản Phẩm</h2>
            <div class="filter-group" style="flex-wrap: wrap;">
                <a href="${pageContext.request.contextPath}/products" class="filter-badge active">Tất cả</a>
                <c:forEach var="cat" items="${categories}">
                    <a href="${pageContext.request.contextPath}/products?categoryId=${cat.id}" class="filter-badge">
                        ${cat.name}
                    </a>
                </c:forEach>
            </div>
        </section>

        <!-- Latest Products Section -->
        <section style="margin-top: 50px;">
            <h2 class="section-title">Sản Phẩm Mới Nhất</h2>
            <div class="product-grid">
                <c:forEach var="product" items="${latestProducts}">
                    <div class="product-card animated-fade">
                        <div class="product-image-container">
                            <span class="product-badge">New</span>
                            <img src="${pageContext.request.contextPath}/images/${product.image}" onerror="this.src='https://placehold.co/400x300/1e293b/f8fafc?text=${product.name}';" alt="${product.name}">
                        </div>
                        <div class="product-info">
                            <span class="product-category">${product.category.name}</span>
                            <a href="${pageContext.request.contextPath}/product-detail?id=${product.id}" class="product-name">
                                ${product.name}
                            </a>
                            <div class="product-price">
                                <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0"/> đ
                            </div>
                            <form action="${pageContext.request.contextPath}/cart/add" method="post">
                                <input type="hidden" name="productId" value="${product.id}">
                                <button type="submit" class="btn btn-primary" style="width: 100%; border-radius: 12px; font-size: 13px;">Thêm Vào Giỏ</button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />
</body>
</html>
