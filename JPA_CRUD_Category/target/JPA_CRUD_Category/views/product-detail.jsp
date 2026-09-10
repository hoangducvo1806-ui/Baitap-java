<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi Tiết Sản Phẩm</title>
    <style>
        .product-detail { display: flex; }
        .product-detail__image { width: 300px; }
        .product-detail__info { margin-left: 20px; }
    </style>
</head>
<body>
    <h2>Chi Tiết Sản Phẩm: ${product.productName}</h2>
    <div class="product-detail">
        <div>
            <img class="product-detail__image" src="<c:url value='/image?fname=${product.images}'/>" alt="${product.productName}"/>
        </div>
        <div class="product-detail__info">
            <h3>Tên: ${product.productName}</h3>
            <h4>Giá: ${product.price} VNĐ</h4>
            <p>Danh mục: ${product.category.categoryname}</p>
            <p>Mô tả: ${product.description}</p>
        </div>
    </div>
    <br/>
    <a href="<c:url value='/product'/>">Quay lại danh sách</a>
</body>
</html>