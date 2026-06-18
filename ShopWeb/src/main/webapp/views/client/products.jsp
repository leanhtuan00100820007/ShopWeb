<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sản phẩm - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="main-content">
        <!-- Search & Filters -->
        <div class="search-filter-section">
            <form action="${pageContext.request.contextPath}/products" method="get" class="search-box">
                <input type="text" name="search" placeholder="Tìm kiếm sản phẩm theo tên..." value="${searchQuery}">
                <button type="submit" class="btn btn-primary">Tìm</button>
            </form>
            
            <form action="${pageContext.request.contextPath}/products" method="get" style="display: flex; gap: 10px; align-items: center; margin-top: 10px; min-width: 320px;">
                <input type="number" name="minPrice" placeholder="Giá tối thiểu" value="${minPrice}" style="padding: 10px; border-radius: 12px; background: rgba(255, 255, 255, 0.05); border: 1px solid var(--glass-border); color: white; width: 120px;">
                <span style="color: var(--text-muted);">đến</span>
                <input type="number" name="maxPrice" placeholder="Giá tối đa" value="${maxPrice}" style="padding: 10px; border-radius: 12px; background: rgba(255, 255, 255, 0.05); border: 1px solid var(--glass-border); color: white; width: 120px;">
                <button type="submit" class="btn btn-secondary" style="padding: 10px 16px;">Lọc</button>
            </form>
        </div>

        <!-- Category Badges -->
        <div style="margin-top: 24px; padding: 0 24px;">
            <div class="filter-group" style="flex-wrap: wrap;">
                <a href="${pageContext.request.contextPath}/products" class="filter-badge ${empty selectedCategoryId ? 'active' : ''}">Tất cả sản phẩm</a>
                <c:forEach var="cat" items="${categories}">
                    <a href="${pageContext.request.contextPath}/products?categoryId=${cat.id}" class="filter-badge ${selectedCategoryId eq cat.id ? 'active' : ''}">
                        ${cat.name}
                    </a>
                </c:forEach>
            </div>
        </div>

        <!-- Products List -->
        <section>
            <h2 class="section-title">Kết quả tìm kiếm</h2>
            
            <c:if test="${empty products}">
                <div style="text-align: center; padding: 60px 0; color: var(--text-muted);">
                    <h3>Không tìm thấy sản phẩm nào phù hợp.</h3>
                </div>
            </c:if>
            
            <div class="product-grid">
                <c:forEach var="product" items="${products}">
                    <div class="product-card animated-fade">
                        <div class="product-image-container">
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

    <jsp:include page="footer.jsp" />
</body>
</html>
