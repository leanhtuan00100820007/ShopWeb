<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ hàng - ShopWeb</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .cart-summary {
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--border-radius);
            padding: 32px;
            margin-top: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(16px);
        }
    </style>
</head>
<body>
    <jsp:include page="header.jsp" />

    <main class="main-content">
        <h1 class="section-title">Giỏ Hàng Của Bạn</h1>

        <c:choose>
            <c:when test="${empty cartItems}">
                <div style="text-align: center; padding: 80px 0; background: var(--card-bg); border: 1px solid var(--glass-border); border-radius: var(--border-radius); backdrop-filter: blur(8px);">
                    <h2 style="color: var(--text-muted); margin-bottom: 24px;">Giỏ hàng của bạn đang trống!</h2>
                    <a href="${pageContext.request.contextPath}/products" class="btn btn-primary">Mua sắm ngay</a>
                </div>
            </c:when>
            
            <c:otherwise>
                <div class="table-container animated-fade">
                    <table>
                        <thead>
                            <tr>
                                <th>Sản phẩm</th>
                                <th>Đơn giá</th>
                                <th style="text-align: center;">Số lượng</th>
                                <th>Thành tiền</th>
                                <th style="text-align: center;">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="item" items="${cartItems}">
                                <tr>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 16px;">
                                            <img src="${pageContext.request.contextPath}/images/${item.image}" onerror="this.src='https://placehold.co/100x100/1e293b/f8fafc?text=${item.productName}';" alt="${item.productName}" style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px; border: 1px solid var(--glass-border);">
                                            <div>
                                                <a href="${pageContext.request.contextPath}/product-detail?id=${item.productId}" style="color: white; text-decoration: none; font-weight: 600;">
                                                    ${item.productName}
                                                </a>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <fmt:formatNumber value="${item.price}" type="number" maxFractionDigits="0"/> đ
                                    </td>
                                    <td style="text-align: center;">
                                        <!-- Update Form -->
                                        <form action="${pageContext.request.contextPath}/cart/update" method="post" style="display: inline-flex; align-items: center; gap: 8px;">
                                            <input type="hidden" name="productId" value="${item.productId}">
                                            <input type="number" name="quantity" value="${item.quantity}" min="1" style="width: 50px; padding: 6px; border-radius: 8px; background: rgba(255,255,255,0.05); border: 1px solid var(--glass-border); color: white; text-align: center;" onchange="this.form.submit()">
                                        </form>
                                    </td>
                                    <td>
                                        <strong><fmt:formatNumber value="${item.subtotal}" type="number" maxFractionDigits="0"/> đ</strong>
                                    </td>
                                    <td style="text-align: center;">
                                        <a href="${pageContext.request.contextPath}/cart/remove?productId=${item.productId}" class="btn btn-danger" style="padding: 6px 12px; font-size: 12px; border-radius: 8px;">Xóa</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Cart Summary -->
                <div class="cart-summary animated-fade">
                    <div>
                        <span style="color: var(--text-muted); font-size: 15px;">Tổng cộng chi phí:</span>
                        <h2 style="font-size: 32px; font-weight: 800; color: white; margin-top: 4px;">
                            <fmt:formatNumber value="${totalAmount}" type="number" maxFractionDigits="0"/> đ
                        </h2>
                    </div>
                    <div style="display: flex; gap: 16px;">
                        <a href="${pageContext.request.contextPath}/cart/clear" class="btn btn-secondary">Xóa toàn bộ giỏ</a>
                        <a href="${pageContext.request.contextPath}/checkout" class="btn btn-primary" style="padding: 14px 28px;">Tiến hành đặt hàng</a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <jsp:include page="footer.jsp" />
</body>
</html>
