-- Script tạo CSDL và dữ liệu mẫu cho Website Kinh Doanh Đồ Da (LeatherShop)
-- Chạy trong phpMyAdmin (XAMPP) -> tab SQL

CREATE DATABASE IF NOT EXISTS leather_shop
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE leather_shop;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_variants;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

-- 1. Người dùng (Khách hàng & Quản trị viên)
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    role ENUM('CUSTOMER', 'ADMIN') NOT NULL DEFAULT 'CUSTOMER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Danh mục sản phẩm đồ da
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
) ENGINE=InnoDB;

-- 3. Sản phẩm chung
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    material VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(12, 0) NOT NULL,
    image_url VARCHAR(255) NOT NULL,
    status TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
) ENGINE=InnoDB;

-- 4. Biến thể sản phẩm (Màu sắc, Size, Tồn kho)
CREATE TABLE product_variants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    color VARCHAR(50) NOT NULL,
    size VARCHAR(20) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    UNIQUE KEY uk_product_color_size (product_id, color, size)
) ENGINE=InnoDB;

-- 5. Đơn hàng
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    receiver_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    shipping_address VARCHAR(255) NOT NULL,
    note VARCHAR(255),
    total_amount DECIMAL(12, 0) NOT NULL,
    status ENUM('PENDING', 'CONFIRMED', 'SHIPPING', 'COMPLETED', 'CANCELLED') NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

-- 6. Chi tiết đơn hàng
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    variant_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12, 0) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (variant_id) REFERENCES product_variants(id)
) ENGINE=InnoDB;

-- ===== DỮ LIỆU MẪU =====
-- Tài khoản demo (mật khẩu gốc đều là: 123456, lưu dưới dạng SHA-256):
--   Admin:    admin@leathershop.vn / 123456
--   Customer: khach@gmail.com      / 123456
INSERT INTO users (full_name, email, password, phone, address, role) VALUES
('Quản trị viên Leather Shop', 'admin@leathershop.vn', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '0901234567', '128 Nguyễn Trãi, Thanh Xuân, Hà Nội', 'ADMIN'),
('Nguyễn Minh Khang', 'khach@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '0987654321', '45 Lê Lợi, Hải Châu, Đà Nẵng', 'CUSTOMER');

INSERT INTO categories (name, description) VALUES
('Giày da nam', 'Giày tây Loafer, Oxford, Chelsea Boot chế tác từ da bò thật nguyên tấm'),
('Túi xách da', 'Cặp công sở, túi đeo chéo da bò sáp và Full-Grain bền bỉ'),
('Ví da', 'Ví đứng, ví ngang và ví dài cầm tay khâu thủ công tinh xảo'),
('Thắt lưng da', 'Thắt lưng da bò nguyên miếng với khóa hợp kim chống gỉ');

INSERT INTO products (category_id, name, material, description, price, image_url, status) VALUES
(1, 'Giày Penny Loafer Cổ Điển', 'Da bò thật nguyên tấm', 'Thiết kế Penny Loafer thanh lịch, lót da thoáng khí, đế cao su đúc chống trượt êm ái cho cả ngày di chuyển.', 1450000, 'assets/images/loafer.jpg', 1),
(1, 'Giày Oxford Công Sở Cap-Toe', 'Da bò sáp nhập khẩu', 'Phom dáng chuẩn quý ông công sở, đường khâu Goodyear chắc chắn, dễ phối vest và quần âu.', 1790000, 'assets/images/oxford.jpg', 1),
(1, 'Giày Chelsea Boot Da Lộn', 'Da lộn cao cấp', 'Cổ chun co giãn ôm chân, bề mặt da lộn xử lý chống bám bụi, phong cách smart-casual hiện đại.', 1950000, 'assets/images/chelsea-boot.jpg', 1),
(2, 'Cặp Da Công Sở Laptop 15.6"', 'Da bò hạt Full-Grain', 'Ngăn chống sốc vừa laptop 15.6 inch, dây đeo vai tháo rời tiện lợi, phù hợp đi làm và công tác.', 2450000, 'assets/images/briefcase.jpg', 1),
(2, 'Túi Đeo Chéo Da Bò Sáp', 'Da bò sáp Crazy Horse', 'Nhỏ gọn đựng iPad mini, sổ tay và phụ kiện hàng ngày, lên nước da càng dùng càng đẹp.', 1280000, 'assets/images/crossbody.jpg', 1),
(3, 'Ví Ngang Da Bò Thủ Công', 'Da bò Veg-Tan', 'Khâu tay chỉ sáp tỉ mỉ, gồm 8 khe thẻ ATM, 2 ngăn tiền phẳng và 1 ngăn ảnh.', 490000, 'assets/images/bifold-wallet.jpg', 1),
(3, 'Ví Dài Cầm Tay Khóa Kéo', 'Da bò Saffiano', 'Chống trầy xước tốt, khóa kéo đồng YKK mượt mà, chứa vừa điện thoại và 12 thẻ.', 780000, 'assets/images/long-wallet.jpg', 1),
(4, 'Thắt Lưng Da Bò Khóa Kim', 'Da bò nguyên miếng', 'Bản rộng 3.5cm dày dặn không bong tróc, khóa hợp kim nguyên khối phong cách tối giản.', 550000, 'assets/images/belt.jpg', 1);

INSERT INTO product_variants (product_id, color, size, stock_quantity) VALUES
(1, 'Đen', '39', 6),
(1, 'Đen', '40', 10),
(1, 'Đen', '41', 8),
(1, 'Nâu bò', '41', 5),
(1, 'Nâu bò', '42', 7),
(2, 'Nâu đậm', '40', 7),
(2, 'Nâu đậm', '41', 9),
(2, 'Đen', '42', 4),
(2, 'Đen', '43', 5),
(3, 'Nâu cà phê', '40', 5),
(3, 'Nâu cà phê', '41', 6),
(3, 'Đen', '42', 4),
(4, 'Nâu cà phê', 'FreeSize', 6),
(4, 'Đen', 'FreeSize', 8),
(5, 'Nâu vàng', 'FreeSize', 9),
(5, 'Nâu đậm', 'FreeSize', 7),
(6, 'Nâu vàng', 'FreeSize', 15),
(6, 'Đen', 'FreeSize', 18),
(7, 'Đen', 'FreeSize', 10),
(7, 'Xanh navy', 'FreeSize', 8),
(8, 'Đen', 'FreeSize', 14),
(8, 'Nâu', 'FreeSize', 11);
