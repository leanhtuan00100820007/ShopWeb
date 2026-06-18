-- Script khởi tạo Cơ sở dữ liệu ShopWebDB cho SQL Server

CREATE DATABASE ShopWebDB;
GO

USE ShopWebDB;
GO

-- 1. Bảng roles (Vai trò)
CREATE TABLE roles (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL
);

-- 2. Bảng users (Người dùng)
CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    phone NVARCHAR(20),
    address NVARCHAR(255),
    role_id INT NOT NULL,
    status BIT DEFAULT 1,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

-- 3. Bảng categories (Danh mục sản phẩm)
CREATE TABLE categories (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL,
    description NVARCHAR(255),
    status BIT DEFAULT 1,
    created_at DATETIME DEFAULT GETDATE()
);

-- 4. Bảng products (Sản phẩm)
CREATE TABLE products (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(150) NOT NULL,
    price FLOAT NOT NULL,
    quantity INT NOT NULL,
    image NVARCHAR(255),
    description NVARCHAR(MAX),
    status BIT DEFAULT 1,
    category_id INT NOT NULL,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- 5. Bảng orders (Đơn hàng)
CREATE TABLE orders (
    id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    receiver_name NVARCHAR(100) NOT NULL,
    receiver_phone NVARCHAR(20) NOT NULL,
    receiver_address NVARCHAR(255) NOT NULL,
    total_amount FLOAT NOT NULL,
    status NVARCHAR(50) DEFAULT 'PENDING', -- PENDING, CONFIRMED, SHIPPING, COMPLETED, CANCELLED
    payment_method NVARCHAR(50) DEFAULT 'COD', -- COD, ONLINE
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 6. Bảng order_details (Chi tiết đơn hàng)
CREATE TABLE order_details (
    id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price FLOAT NOT NULL,
    subtotal FLOAT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- 7. Bảng reviews (Đánh giá & Bình luận)
CREATE TABLE reviews (
    id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    content NVARCHAR(MAX),
    status BIT DEFAULT 1,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- 8. Bảng product_variants (Biến thể sản phẩm)
CREATE TABLE product_variants (
    id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT NOT NULL,
    size NVARCHAR(50),
    color NVARCHAR(50),
    price FLOAT, -- Giá của biến thể (nếu có, không thì dùng giá gốc sản phẩm)
    quantity INT, -- Số lượng tồn kho riêng cho biến thể này
    status BIT DEFAULT 1,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Thêm dữ liệu mẫu cơ bản
INSERT INTO roles (name) VALUES ('ADMIN'), ('USER');

-- Mật khẩu mặc định là '123456' (sau này có thể sử dụng BCrypt hoặc MD5/SHA256, tạm thời lưu text hoặc hash)
INSERT INTO users (full_name, email, password, phone, address, role_id, status)
VALUES 
(N'Quản trị viên', 'admin@shopweb.com', 'e10adc3949ba59abbe56e057f20f883e', '0987654321', N'Hà Nội', 1, 1), -- md5('123456')
(N'Khách hàng 1', 'user@shopweb.com', 'e10adc3949ba59abbe56e057f20f883e', '0123456789', N'Hồ Chí Minh', 2, 1);

INSERT INTO categories (name, description, status)
VALUES 
(N'Điện thoại', N'Các sản phẩm điện thoại di động', 1),
(N'Laptop', N'Máy tính xách tay các hãng', 1),
(N'Phụ kiện', N'Tai nghe, cáp sạc, chuột bàn phím', 1);

INSERT INTO products (name, price, quantity, image, description, category_id)
VALUES
(N'iPhone 15 Pro Max', 30000000, 50, 'iphone15.jpg', N'Màn hình Dynamic Island, chip A17 Pro siêu mạnh.', 1),
(N'MacBook Air M3', 28000000, 30, 'macbookm3.jpg', N'Thiết kế mỏng nhẹ, pin cực trâu.', 2),
(N'Tai nghe AirPods Pro 2', 5500000, 100, 'airpods.jpg', N'Chống ồn chủ động, âm thanh sống động.', 3);
