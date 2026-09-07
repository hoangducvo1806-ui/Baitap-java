# Hướng Dẫn Cài Đặt & Chạy Dự Án User Profile (JPA + Multipart Upload + SiteMesh)

Dự án Java Web mẫu hoàn chỉnh xây dựng chức năng **Hồ Sơ Người Dùng (Profile)** với các tính năng:
- Cập nhật thông tin: **Họ và tên (`fullname`)**, **Số điện thoại (`phone`)**.
- Tải lên ảnh đại diện: **Upload file bằng `multipart/form-data`** qua Servlet 3.x `@MultipartConfig`.
- Quản lý dữ liệu bền vững: **JPA (Hibernate)** với mô hình DAO - Service - Controller.
- Quản lý giao diện: **SiteMesh 2.4.2** phân tách Layout (Header, Navbar hiển thị Avatar/Fullname, Footer, Body).
- Trực quan hóa: Xem trước ảnh đại diện tức thì (**Instant Image Preview**) bằng JavaScript trước khi submit.

---

## 1. Cấu Trúc Dự Án

```text
user-profile-jpa-sitemesh/
├── pom.xml                                  # Maven dependencies (JPA, Hibernate, SiteMesh, MySQL, JSTL)
├── database.sql                             # File script tạo database & bảng users mẫu
├── src/
│   ├── main/
│   │   ├── java/vn/edu/project/
│   │   │   ├── configs/
│   │   │   │   └── JpaConfig.java           # Quản lý EntityManagerFactory & EntityManager
│   │   │   ├── constants/
│   │   │   │   └── Constant.java            # Hằng số cấu hình & đường dẫn thư mục upload
│   │   │   ├── entities/
│   │   │   │   └── User.java                # JPA Entity (@Entity, @Table, @Column)
│   │   │   ├── daos/
│   │   │   │   ├── IUserDao.java
│   │   │   │   └── impl/UserDaoImpl.java    # Xử lý CSDL bằng EntityManager (merge, find,...)
│   │   │   ├── services/
│   │   │   │   ├── IUserService.java
│   │   │   │   └── impl/UserServiceImpl.java
│   │   │   └── controllers/
│   │   │       ├── ProfileController.java   # Servlet GET hiển thị, POST xử lý multipart upload
│   │   │       └── ImageServlet.java        # Servlet stream ảnh từ ổ đĩa lên browser
│   │   ├── resources/
│   │   │   └── META-INF/
│   │   │       └── persistence.xml          # Cấu hình Hibernate JPA & kết nối Database
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── web.xml                  # Khai báo SiteMesh Filter & UTF-8
│   │       │   ├── decorators.xml           # Khai báo decorator layout SiteMesh
│   │       │   └── views/
│   │       │       ├── decorators/
│   │       │       │   └── web.jsp          # Layout chuẩn: Header, Nav, sitemesh:body, Footer
│   │       │       └── web/
│   │       │           └── profile.jsp      # Giao diện Form cập nhật Profile & Preview Avatar
```

---

## 2. Các Bước Thiết Lập CSDL

### Cách 1: Sử dụng MySQL (Mặc định)
1. Mở MySQL Workbench hoặc phpMyAdmin / HeidiSQL.
2. Chạy file script [database.sql](database.sql):
   ```sql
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

   INSERT INTO `users` (`username`, `password`, `email`, `fullname`, `phone`, `images`)
   VALUES ('hoangduc', '123456', 'hoangduc@example.com', 'Lê Hoàng Đức', '0912345678', NULL);
   ```
3. Mở file `src/main/resources/META-INF/persistence.xml` kiểm tra `username` và `password` CSDL MySQL của bạn (mặc định là `root` / `123456`).

### Cách 2: Sử dụng Microsoft SQL Server
Nếu dùng SQL Server, bạn mở file `src/main/resources/META-INF/persistence.xml`, comment khối MySQL và bỏ comment khối cấu hình SQL Server.

---

## 3. Cách Import và Chạy Dự Án Trên Eclipse

1. Mở **Eclipse IDE for Enterprise Java and Web Developers**.
2. Chọn **File** -> **Import...** -> Chọn **Maven** -> **Existing Maven Projects** -> Bấm **Next**.
3. Tại mục **Root Directory**, bấm **Browse...** và trỏ đến thư mục:
   `C:\Users\HOANGDUC\.gemini\antigravity\scratch\user-profile-jpa-sitemesh`
4. Bấm **Finish** để Eclipse import và tự động tải thư viện.
5. Cấu hình Server Tomcat:
   - Tại tab **Servers**, nhấp chuột phải chọn **New** -> **Server** -> Chọn **Apache Tomcat v9.0**.
   - Thêm project `user-profile-jpa-sitemesh` vào danh sách **Configured**.
   - Nhấp đúp vào Server Tomcat, tại mục **Timeouts** có thể tăng Start timeout lên 60s.
6. Chạy dự án:
   - Nhấp chuột phải vào dự án -> **Run As** -> **Run on Server**.
   - Trình duyệt sẽ mở URL: `http://localhost:8080/user-profile-jpa-sitemesh/profile`.

---

## 4. Kiểm Thử Chức Năng Profile

1. **Hiển thị thông tin**:
   - Khi truy cập `/profile`, hệ thống tự động nạp user (nếu chưa đăng nhập, tự động demo tài khoản `hoangduc`).
   - Giao diện được SiteMesh tự động bọc trong layout `web.jsp` (có Navbar hiển thị ảnh đại diện và tên).
2. **Cập nhật họ tên & số điện thoại (không đổi ảnh)**:
   - Nhập tên mới và số điện thoại mới.
   - Bấm **Lưu thay đổi** -> Dữ liệu được cập nhật vào CSDL qua `em.merge()`, ảnh cũ vẫn được bảo toàn.
3. **Cập nhật ảnh đại diện mới**:
   - Bấm vào icon camera hoặc nút **Tải ảnh lên**.
   - Chọn một file ảnh từ máy tính -> Ảnh hiển thị xem trước tức thì trên khung tròn.
   - Bấm **Lưu thay đổi**:
     - Controller `@MultipartConfig` nhận `Part images`.
     - File ảnh được lưu an toàn vào `C:\uploads`.
     - Tên file lưu vào cột `images` trong CSDL.
     - Sau khi lưu, trang tự làm mới và cả Avatar to lẫn Avatar nhỏ trên thanh Navbar đều cập nhật ảnh mới.
