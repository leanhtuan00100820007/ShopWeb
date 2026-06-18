<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.name} - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .detail-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-top: 40px;
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--border-radius);
            padding: 40px;
            backdrop-filter: blur(16px);
        }
        .detail-img {
            width: 100%;
            height: 400px;
            background: rgba(0, 0, 0, 0.2);
            border-radius: var(--border-radius);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            border: 1px solid var(--glass-border);
        }
        .detail-img img {
            max-width: 100%;
            max-height: 100%;
            object-fit: cover;
        }
        .review-box {
            margin-top: 40px;
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--border-radius);
            padding: 32px;
        }
        .review-item {
            border-bottom: 1px solid var(--glass-border);
            padding: 16px 0;
        }
        .review-item:last-child {
            border-bottom: none;
        }
        .star-rating {
            color: #fbbf24;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="main-content">
        <div class="detail-container animated-fade">
            <!-- Left: Image -->
            <div class="detail-img">
                <img src="${pageContext.request.contextPath}/images/${product.image}" onerror="this.src='https://placehold.co/500x400/1e293b/f8fafc?text=${product.name}';" alt="${product.name}">
            </div>

            <!-- Right: Product Info -->
            <div style="display: flex; flex-direction: column; justify-content: center;">
                <span class="product-category" style="font-size: 14px;">${product.category.name}</span>
                <h1 style="font-size: 36px; font-weight: 700; margin: 12px 0; letter-spacing: -0.5px;">${product.name}</h1>
                
                <div style="font-size: 28px; font-weight: 800; color: #fff; margin-bottom: 24px;">
                    <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0"/> đ
                </div>

                <div style="margin-bottom: 24px; color: var(--text-muted); line-height: 1.6;">
                    <h3>Mô tả sản phẩm:</h3>
                    <p style="margin-top: 8px;">${product.description}</p>
                </div>

                <div style="margin-bottom: 24px;">
                    <strong>Tình trạng:</strong> 
                    <c:choose>
                        <c:when test="${product.quantity > 0}">
                            <span style="color: var(--success-color); font-weight: 600;">Còn hàng (${product.quantity} sản phẩm)</span>
                        </c:when>
                        <c:otherwise>
                            <span style="color: var(--error-color); font-weight: 600;">Hết hàng</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Product Variants (if any exist in DB) -->
                <c:if test="${not empty product.variants}">
                    <div style="margin-bottom: 24px;">
                        <h3>Biến thể (Size / Màu):</h3>
                        <div style="display: flex; gap: 10px; margin-top: 8px;">
                            <c:forEach var="variant" items="${product.variants}">
                                <c:if var="vStatus" test="${variant.status}">
                                    <span style="padding: 6px 12px; background: rgba(255,255,255,0.05); border: 1px solid var(--glass-border); border-radius: 8px; font-size: 13px;">
                                        ${variant.size} - ${variant.color} (<fmt:formatNumber value="${variant.price}" type="number" maxFractionDigits="0"/> đ)
                                    </span>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>

                <!-- Add to Cart Form -->
                <c:if test="${product.quantity > 0}">
                    <form action="${pageContext.request.contextPath}/cart/add" method="post" style="display: flex; gap: 16px; align-items: center;">
                        <input type="hidden" name="productId" value="${product.id}">
                        
                        <div style="display: flex; align-items: center; background: rgba(255,255,255,0.05); border: 1px solid var(--glass-border); border-radius: var(--border-radius); overflow: hidden;">
                            <span style="padding: 12px 16px; color: var(--text-muted); font-size: 14px;">Số lượng</span>
                            <input type="number" name="quantity" value="1" min="1" max="${product.quantity}" style="border: none; background: transparent; width: 60px; text-align: center; color: white; outline: none; padding: 12px 0;">
                        </div>
                        
                        <button type="submit" class="btn btn-primary" style="padding: 14px 28px; font-size: 15px; flex-grow: 1;">
                            Thêm Vào Giỏ Hàng
                        </button>
                    </form>
                </c:if>
            </div>
        </div>

        <!-- Reviews & Comments Section -->
        <div class="review-box animated-fade">
            <h2 style="font-size: 24px; font-weight: 700; margin-bottom: 24px; border-bottom: 1px solid var(--glass-border); padding-bottom: 12px;">Đánh giá & Nhận xét</h2>
            
            <!-- List of Reviews -->
            <c:if test="${empty reviews}">
                <p style="color: var(--text-muted); margin-bottom: 24px;">Chưa có nhận xét nào cho sản phẩm này. Hãy là người đầu tiên đánh giá!</p>
            </c:if>
            <c:forEach var="rev" items="${reviews}">
                <div class="review-item">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 8px;">
                        <strong>${rev.user.fullName}</strong>
                        <span style="font-size: 12px; color: var(--text-muted);"><fmt:formatDate value="${rev.createdAt}" pattern="dd/MM/yyyy HH:mm"/></span>
                    </div>
                    <div class="star-rating" style="margin-bottom: 8px;">
                        <c:forEach begin="1" end="5" var="i">
                            <c:choose>
                                <c:when test="${i <= rev.rating}">★</c:when>
                                <c:otherwise>☆</c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </div>
                    <p style="font-size: 15px; color: var(--text-primary);">${rev.content}</p>
                </div>
            </c:forEach>

            <!-- Add Review Form (Only for logged in users) -->
            <div style="margin-top: 32px; border-top: 1px solid var(--glass-border); padding-top: 24px;">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <h3 style="font-size: 18px; font-weight: 600; margin-bottom: 16px;">Gửi đánh giá của bạn</h3>
                        <form action="${pageContext.request.contextPath}/product-detail" method="post">
                            <input type="hidden" name="productId" value="${product.id}">
                            
                            <div class="form-group">
                                <label for="rating">Đánh giá số sao</label>
                                <select name="rating" id="rating" style="max-width: 150px;" required>
                                    <option value="5">5 sao (Xuất sắc)</option>
                                    <option value="4">4 sao (Rất tốt)</option>
                                    <option value="3">3 sao (Bình thường)</option>
                                    <option value="2">2 sao (Kém)</option>
                                    <option value="1">1 sao (Rất tệ)</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="content">Nội dung nhận xét</label>
                                <textarea name="content" id="content" rows="4" placeholder="Nhập cảm nhận của bạn về sản phẩm..." required></textarea>
                            </div>

                            <button type="submit" class="btn btn-primary">Gửi đánh giá</button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <p style="color: var(--text-muted);">Bạn phải <a href="${pageContext.request.contextPath}/login" style="color: var(--accent-color); text-decoration: none; font-weight: 600;">đăng nhập</a> để gửi nhận xét về sản phẩm.</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
