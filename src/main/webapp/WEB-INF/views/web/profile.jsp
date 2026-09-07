<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Hồ Sơ Cá Nhân - Cập Nhật Thông Tin</title>
    <style>
        .profile-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.08);
            background: #fff;
            overflow: hidden;
        }
        .profile-header {
            background: linear-gradient(135deg, #0d6efd, #0b5ed7);
            color: #fff;
            padding: 24px 30px;
        }
        .avatar-wrapper {
            position: relative;
            width: 160px;
            height: 160px;
            margin: 0 auto 20px;
        }
        .avatar-img {
            width: 160px;
            height: 160px;
            object-fit: cover;
            border-radius: 50%;
            border: 4px solid #fff;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
            background-color: #f8f9fa;
        }
        .avatar-upload-btn {
            position: absolute;
            bottom: 5px;
            right: 5px;
            background: #0d6efd;
            color: #fff;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            border: 2px solid #fff;
            transition: all 0.2s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        .avatar-upload-btn:hover {
            background: #0b5ed7;
            transform: scale(1.08);
        }
        .form-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 6px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-10">

            <!-- THÔNG BÁO THÀNH CÔNG HOẶC THẤT BẠI -->
            <c:if test="${not empty sessionScope.successMsg}">
                <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                    <i class="fa-solid fa-circle-check me-2"></i>${sessionScope.successMsg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
                <c:remove var="successMsg" scope="session"/>
            </c:if>

            <c:if test="${not empty sessionScope.errorMsg}">
                <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                    <i class="fa-solid fa-triangle-exclamation me-2"></i>${sessionScope.errorMsg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
                <c:remove var="errorMsg" scope="session"/>
            </c:if>

            <!-- FORM PROFILE MULTIPART -->
            <div class="profile-card">
                <div class="profile-header">
                    <h4 class="mb-1"><i class="fa-solid fa-user-gear me-2"></i>Cài Đặt Hồ Sơ Cá Nhân</h4>
                    <p class="mb-0 opacity-75 small">Cập nhật họ và tên, số điện thoại và tải lên ảnh đại diện mới</p>
                </div>

                <div class="p-4 p-md-5">
                    <form action="${pageContext.request.contextPath}/profile/update" 
                          method="post" 
                          enctype="multipart/form-data" 
                          id="profileForm">

                        <div class="row align-items-center">
                            <!-- CỘT BÊN TRÁI: AVATAR & NÚT CHỌN ẢNH -->
                            <div class="col-md-4 text-center border-end-md pb-4 pb-md-0">
                                <div class="avatar-wrapper">
                                    <c:choose>
                                        <c:when test="${not empty user.images}">
                                            <img id="previewAvatar" 
                                                 src="${pageContext.request.contextPath}/image?fname=${user.images}" 
                                                 alt="Avatar" 
                                                 class="avatar-img">
                                        </c:when>
                                        <c:otherwise>
                                            <img id="previewAvatar" 
                                                 src="https://ui-avatars.com/api/?name=${user.fullname}&background=0D8ABC&color=fff&size=200" 
                                                 alt="Avatar" 
                                                 class="avatar-img">
                                        </c:otherwise>
                                    </c:choose>

                                    <!-- Nút icon camera để trigger chọn file -->
                                    <label for="imageInput" class="avatar-upload-btn" title="Chọn ảnh đại diện mới">
                                        <i class="fa-solid fa-camera"></i>
                                    </label>
                                </div>

                                <!-- Input file ẩn được kích hoạt qua label hoặc nút bấm -->
                                <input type="file" 
                                       name="images" 
                                       id="imageInput" 
                                       class="d-none" 
                                       accept="image/png, image/jpeg, image/jpg, image/webp">

                                <div>
                                    <label for="imageInput" class="btn btn-outline-primary btn-sm mb-2">
                                        <i class="fa-solid fa-cloud-arrow-up me-1"></i>Tải ảnh lên
                                    </label>
                                    <p class="text-muted small mb-0">Hỗ trợ JPG, PNG, WEBP (Tối đa 10MB)</p>
                                </div>
                            </div>

                            <!-- CỘT BÊN PHẢI: CÁC TRƯỜNG THÔNG TIN -->
                            <div class="col-md-8 ps-md-4">
                                <div class="row g-3">
                                    <!-- Tên đăng nhập (Readonly) -->
                                    <div class="col-md-6">
                                        <label class="form-label">
                                            <i class="fa-solid fa-user me-1 text-muted"></i>Tên đăng nhập
                                        </label>
                                        <input type="text" class="form-control bg-light" value="${user.username}" readonly>
                                    </div>

                                    <!-- Email (Readonly) -->
                                    <div class="col-md-6">
                                        <label class="form-label">
                                            <i class="fa-solid fa-envelope me-1 text-muted"></i>Địa chỉ Email
                                        </label>
                                        <input type="email" class="form-control bg-light" value="${user.email}" readonly>
                                    </div>

                                    <!-- Họ và tên (Cập nhật) -->
                                    <div class="col-12">
                                        <label for="fullname" class="form-label">
                                            <i class="fa-solid fa-signature me-1 text-primary"></i>Họ và tên <span class="text-danger">*</span>
                                        </label>
                                        <input type="text" 
                                               class="form-control" 
                                               id="fullname" 
                                               name="fullname" 
                                               value="${user.fullname}" 
                                               placeholder="Nhập đầy đủ họ và tên" 
                                               required>
                                    </div>

                                    <!-- Số điện thoại (Cập nhật) -->
                                    <div class="col-12">
                                        <label for="phone" class="form-label">
                                            <i class="fa-solid fa-phone me-1 text-primary"></i>Số điện thoại
                                        </label>
                                        <input type="tel" 
                                               class="form-control" 
                                               id="phone" 
                                               name="phone" 
                                               value="${user.phone}" 
                                               placeholder="Ví dụ: 0912345678"
                                               pattern="[0-9]{10,11}">
                                        <div class="form-text">Số điện thoại bao gồm 10 hoặc 11 chữ số.</div>
                                    </div>

                                    <!-- Nút Hành Động -->
                                    <div class="col-12 mt-4 pt-2">
                                        <button type="submit" class="btn btn-primary px-4 py-2 me-2 shadow-sm">
                                            <i class="fa-solid fa-floppy-disk me-1"></i>Lưu Thay Đổi
                                        </button>
                                        <a href="${pageContext.request.contextPath}/profile" class="btn btn-light px-4 py-2 border">
                                            Hủy
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- JAVASCRIPT: XEM TRƯỚC ẢNH NGAY KHI CHỌN FILE -->
<script>
    document.getElementById('imageInput').addEventListener('change', function (event) {
        const file = event.target.files[0];
        if (file) {
            // Kiểm tra kích thước file (tối đa 10MB)
            if (file.size > 10 * 1024 * 1024) {
                alert('Dung lượng ảnh vượt quá giới hạn 10MB! Vui lòng chọn ảnh nhỏ hơn.');
                this.value = '';
                return;
            }

            // Đọc file và hiển thị preview
            const reader = new FileReader();
            reader.onload = function (e) {
                document.getElementById('previewAvatar').src = e.target.result;
            };
            reader.readAsDataURL(file);
        }
    });
</script>
</body>
</html>
