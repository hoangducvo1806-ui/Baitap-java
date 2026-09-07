<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="sitemesh" uri="http://www.opensymphony.com/sitemesh/decorator"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:title default="Hệ Thống Quản Lý" /></title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        :root {
            --primary-color: #0d6efd;
            --bg-light: #f4f6f9;
        }
        body {
            background-color: var(--bg-light);
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar-brand {
            font-weight: 700;
            letter-spacing: 0.5px;
        }
        .main-content {
            flex: 1;
            padding: 30px 0;
        }
        .nav-avatar-img {
            width: 38px;
            height: 38px;
            object-fit: cover;
            border-radius: 50%;
            border: 2px solid #fff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        footer {
            background-color: #212529;
            color: #adb5bd;
            padding: 20px 0;
            margin-top: auto;
        }
    </style>

    <sitemesh:head/>
</head>
<body>
    <!-- HEADER & NAVBAR -->
    <header>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
            <div class="container">
                <a class="navbar-brand text-primary" href="${pageContext.request.contextPath}/profile">
                    <i class="fa-solid fa-layer-group me-2"></i>JPA SiteMesh Portal
                </a>
                
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                    <span class="navbar-toggler-nav"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarMain">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/profile">
                                <i class="fa-solid fa-house me-1"></i>Trang chủ
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="${pageContext.request.contextPath}/profile">
                                <i class="fa-solid fa-id-card me-1"></i>Hồ sơ cá nhân
                            </a>
                        </li>
                    </ul>

                    <!-- USER INFO & AVATAR TRÊN NAVBAR -->
                    <div class="d-flex align-items-center">
                        <c:choose>
                            <c:when test="${not empty sessionScope.account}">
                                <div class="dropdown">
                                    <a class="text-white text-decoration-none dropdown-toggle d-flex align-items-center" href="#" role="button" data-bs-toggle="dropdown">
                                        <c:choose>
                                            <c:when test="${not empty sessionScope.account.images}">
                                                <img src="${pageContext.request.contextPath}/image?fname=${sessionScope.account.images}" 
                                                     class="nav-avatar-img me-2" alt="Avatar">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="https://ui-avatars.com/api/?name=${sessionScope.account.fullname}&background=0D8ABC&color=fff" 
                                                     class="nav-avatar-img me-2" alt="Avatar">
                                            </c:otherwise>
                                        </c:choose>
                                        <span>${sessionScope.account.fullname}</span>
                                    </a>
                                    <ul class="dropdown-menu dropdown-menu-end shadow">
                                        <li>
                                            <a class="dropdown-item" href="${pageContext.request.contextPath}/profile">
                                                <i class="fa-regular fa-user me-2"></i>Tài khoản của tôi
                                            </a>
                                        </li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li>
                                            <a class="dropdown-item text-danger" href="#">
                                                <i class="fa-solid fa-right-from-bracket me-2"></i>Đăng xuất
                                            </a>
                                        </li>
                                    </ul>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <a href="#" class="btn btn-outline-light btn-sm">Đăng nhập</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </nav>
    </header>

    <!-- PHẦN THÂN TRANG DO SITEMESH CHÈN VÀO -->
    <main class="main-content">
        <sitemesh:body/>
    </main>

    <!-- FOOTER CHUNG CHO MỌI TRANG -->
    <footer>
        <div class="container text-center">
            <p class="mb-0">© 2026 Quản lý Hồ sơ Người dùng | Lập trình Web JPA &amp; SiteMesh Decorator</p>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
