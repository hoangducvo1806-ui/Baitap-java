-- =======================================================
-- KỊCH BẢN TẠO CSDL VÀ BẢNG CHO MYSQL
-- =======================================================
CREATE DATABASE IF NOT EXISTS `user_demo` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `user_demo`;

CREATE TABLE IF NOT EXISTS `users` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(50) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `email` VARCHAR(100),
    `fullname` VARCHAR(100),
    `phone` VARCHAR(20),
    `images` VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm dữ liệu mẫu ban đầu
INSERT INTO `users` (`username`, `password`, `email`, `fullname`, `phone`, `images`)
VALUES 
('hoangduc', '123456', 'hoangduc@example.com', 'Lê Hoàng Đức', '0912345678', NULL),
('nguyenvana', '123456', 'vana@example.com', 'Nguyễn Văn A', '0987654321', NULL);


-- =======================================================
-- KỊCH BẢN CHO MICROSOFT SQL SERVER (NẾU DÙNG SQL SERVER)
-- =======================================================
/*
CREATE DATABASE user_demo;
GO
USE user_demo;
GO

CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    fullname NVARCHAR(100),
    phone VARCHAR(20),
    images NVARCHAR(255)
);
GO

INSERT INTO users (username, password, email, fullname, phone, images)
VALUES 
('hoangduc', '123456', 'hoangduc@example.com', N'Lê Hoàng Đức', '0912345678', NULL),
('nguyenvana', '123456', 'vana@example.com', N'Nguyễn Văn A', '0987654321', NULL);
GO
*/
