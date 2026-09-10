<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Trang Chủ - Top 10 Sản Phẩm Mới</title>
    <style>
        .product-grid { display: flex; flex-wrap: wrap; }
        .product-card { border: 1px solid #ccc; margin: 10px; padding: 10px; width: 180px; }
        .product-card-image { width: 100%; height: 150px; }
    </style>
</head>
<body>
    <h2>Top 10 Sản Phẩm Mới Nhất</h2>
    <div class="product-grid">
        <c:forEach items="${top10Products}" var="product">
            <div class="product-card">
                <a href="<c:url value='/product/detail?id=${product.productId}'/>">
                    <img class="product-card-image" src="<c:url value='/image?fname=${product.images}'/>" alt="${product.productName}"/>
                    <h4>${product.productName}</h4>
                </a>
                <p>Giá: ${product.price} VNĐ</p>
            </div>
        </c:forEach>
    </div>
    <br/>
    <a href="<c:url value='/product'/>">Xem tất cả sản phẩm (Có phân trang)</a>
    <p>
        <a href="<c:url value='/login'/>">Đăng nhập</a> |
        <a href="<c:url value='/register'/>">Đăng ký</a>
    </p>
</body>
</html>