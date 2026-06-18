# Kế hoạch thực hiện dự án Web bán hàng

Dự án này nhằm xây dựng một trang web bán hàng trực tuyến với đầy đủ 2 phân hệ: **Client** (dành cho người mua hàng) và **Admin** (dành cho quản trị viên). Hệ thống được phát triển trên nền tảng Java Web truyền thống, sử dụng kiến trúc MVC, JPA/Hibernate để quản lý cơ sở dữ liệu SQL Server, và chạy trên Tomcat.

---

## User Review Required

> [!IMPORTANT]
> **Yêu cầu chuẩn bị môi trường:**
> 1. **SQL Server:** Bạn cần cài đặt SQL Server và SQL Server Management Studio (SSMS) trên máy tính của mình.
> 2. **JDK & Maven:** Hãy đảm bảo máy đã cài đặt JDK (khuyến nghị JDK 17 hoặc 21) và Maven đã cấu hình biến môi trường (`PATH`).
> 3. **Tomcat:** Cài đặt Apache Tomcat 9 hoặc Tomcat 10 để chạy ứng dụng Web (định dạng WAR).

> [!WARNING]
> **Kết nối cơ sở dữ liệu:**
> Cần thống nhất thông tin đăng nhập SQL Server (Username, Password) để cấu hình file `persistence.xml`. Mặc định sẽ sử dụng cổng `1433` và tài khoản `sa`.

---

## Open Questions

> [!IMPORTANT]
> Vui lòng phản hồi các câu hỏi dưới đây để chúng tôi điều chỉnh kế hoạch chính xác nhất:
> 1. **Phiên bản Java & Tomcat:** Bạn muốn sử dụng Java 17 + Tomcat 9 (Jakarta EE 8 / javax.servlet) hay Java 21 + Tomcat 10 (Jakarta EE 10 / jakarta.servlet)? Điều này ảnh hưởng lớn đến thư viện import trong code.
> 2. **Tài khoản SQL Server:** Bạn sẽ sử dụng xác thực Windows Authentication hay SQL Server Authentication (username/password)? Nếu sử dụng username/password, xin vui lòng cho biết thông tin để cấu hình sẵn.
> 3. **Giao diện Client & Admin:** Bạn muốn tự viết CSS thuần kèm Bootstrap 5, hay có sẵn template HTML/CSS nào muốn tích hợp vào dự án không?

---

## Proposed Changes

Chúng ta sẽ khởi tạo dự án mới hoàn toàn trong thư mục workspace `h:\CODE_VS_AI`. 

### 1. Database Setup (SQL Server)
Khởi tạo cơ sở dữ liệu và các bảng cần thiết theo mô hình đề xuất.

#### [NEW] [db_setup.sql](file:///h:/CODE_VS_AI/db_setup.sql)
Tạo tệp script SQL chứa các lệnh khởi tạo Database và bảng:
- `roles`, `users`
- `categories`, `products`, `product_variants`
- `orders`, `order_details`
- `reviews`

---

### 2. Project Setup (Maven Web)
Khởi tạo cấu trúc dự án Java Web Standard.

#### [NEW] [pom.xml](file:///h:/CODE_VS_AI/ShopWeb/pom.xml)
Tập tin cấu hình Maven chứa các dependency chính:
- `Servlet API` (javax hoặc jakarta)
- `JSP/JSTL`
- `Hibernate Core`
- `Jakarta Persistence API`
- `SQL Server JDBC Driver`

#### [NEW] Thư mục packages trong src:
- `src/main/java/controller/client`, `controller/admin`, `controller/auth`
- `src/main/java/entity`
- `src/main/java/dao`
- `src/main/java/service`
- `src/main/java/filter`
- `src/main/java/util`
- `src/main/java/dto`

---

### 3. JPA/Hibernate Configuration
Cấu hình kết nối cơ sở dữ liệu.

#### [NEW] [persistence.xml](file:///h:/CODE_VS_AI/ShopWeb/src/main/resources/META-INF/persistence.xml)
Khai báo driver, URL kết nối, username, password và cấu hình Hibernate Dialect.

#### [NEW] [JpaUtil.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/util/JpaUtil.java)
Lớp tiện ích cung cấp `EntityManagerFactory` và `EntityManager`.

---

### 4. Entity & JPA Mapping
Ánh xạ các bảng cơ sở dữ liệu thành thực thể Java.

#### [NEW] [Role.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/Role.java)
#### [NEW] [User.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/User.java)
#### [NEW] [Category.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/Category.java)
#### [NEW] [Product.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/Product.java)
#### [NEW] [Order.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/Order.java)
#### [NEW] [OrderDetail.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/OrderDetail.java)
#### [NEW] [Review.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/Review.java)
#### [NEW] [ProductVariant.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/entity/ProductVariant.java)

---

### 5. DAO (Data Access Object) Layer
Lớp tương tác trực tiếp với cơ sở dữ liệu thông qua JPA.

#### [NEW] DAO cơ bản
- `CategoryDAO.java`
- `ProductDAO.java`
- `UserDAO.java`
- `OrderDAO.java`
- `OrderDetailDAO.java`
- `ReviewDAO.java`

---

### 6. Service & Business Layer
Lớp xử lý nghiệp vụ của ứng dụng.

#### [NEW] Service Classes
- `AuthService.java` (Đăng nhập, đăng ký, mã hóa mật khẩu)
- `CategoryService.java` & `ProductService.java` (Nghiệp vụ sản phẩm)
- `CartService.java` (Quản lý giỏ hàng lưu trữ trong Session)
- `OrderService.java` (Tạo đơn hàng, lịch sử đơn hàng)
- `ReviewService.java` (Đánh giá)

---

### 7. Filter Security (Phân quyền)
Kiểm soát truy cập các trang yêu cầu đăng nhập hoặc quyền Admin.

#### [NEW] [AuthFilter.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/filter/AuthFilter.java)
Chặn truy cập trái phép vào `/cart`, `/checkout`, `/order-history`, `/order-detail`.

#### [NEW] [AdminFilter.java](file:///h:/CODE_VS_AI/ShopWeb/src/main/java/filter/AdminFilter.java)
Chặn các tài khoản không phải ADMIN truy cập vào các đường dẫn dạng `/admin/*`.

---

### 8. Presentation Layer (Servlets & JSP Views)

#### [NEW] JSP Files (Giao diện Client)
- `home.jsp` (Trang chủ)
- `products.jsp` (Danh sách sản phẩm + tìm kiếm, lọc)
- `product-detail.jsp` (Chi tiết sản phẩm + đánh giá)
- `cart.jsp` (Giỏ hàng)
- `checkout.jsp` (Thanh toán COD / Online mô phỏng)
- `order-history.jsp` & `order-detail.jsp` (Lịch sử đặt hàng)

#### [NEW] JSP Files (Giao diện Admin)
- `dashboard.jsp` (Thống kê doanh thu, số đơn, người dùng)
- `category-list.jsp` & `category-form.jsp` (Quản lý danh mục)
- `product-list.jsp` & `product-form.jsp` (Quản lý sản phẩm & biến thể)
- `order-list.jsp` & `order-detail.jsp` (Duyệt đơn hàng và trạng thái)
- `user-list.jsp` (Quản lý người dùng, khóa/mở)
- `review-list.jsp` (Quản lý bình luận)

---

## Verification Plan

### Automated Tests
- Do dự án Java Servlet/JSP truyền thống, chúng ta sẽ tạo một lớp Main hoặc Test Runner bằng JUnit để chạy thử kết nối Database và kiểm tra các phương thức CRUD của DAO/Service trước khi khởi động giao diện Web.
- Lệnh chạy kiểm thử: `mvn clean test` hoặc chạy file Java test trực tiếp.

### Manual Verification
1. Chạy ứng dụng trên máy chủ Tomcat local.
2. Truy cập cổng `http://localhost:8080/ShopWeb`.
3. Kiểm thử luồng Đăng ký -> Đăng nhập -> Xem sản phẩm -> Thêm vào giỏ hàng -> Đặt hàng -> Admin duyệt đơn -> Xem thống kê doanh thu.
4. Kiểm thử các chức năng phân quyền bằng cách cố tình truy cập `/admin` bằng tài khoản thường hoặc chưa đăng nhập.
