<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Danh Sách Sản Phẩm</title>
    <style>
        .product-grid { display: flex; flex-wrap: wrap; }
        .product-card { border: 1px solid #ccc; margin: 10px; padding: 10px; width: 200px; }
        .product-card-image { width: 100%; height: 160px; }
        .pagination { margin-top: 20px; }
        .page-link { padding: 5px 10px; border: 1px solid #ccc; text-decoration: none; }
        .page-link--active { background-color: blue; color: white; }
    </style>
</head>
<body>
    <h2>Tất Cả Sản Phẩm (Phân trang 6sp/trang)</h2>
    <div class="product-grid">
        <c:forEach items="${productList}" var="product">
            <div class="product-card">
                <a href="<c:url value='/product/detail?id=${product.productId}'/>">
                    <img class="product-card-image" src="<c:url value='/image?fname=${product.images}'/>" alt="${product.productName}"/>
                    <h4>${product.productName}</h4>
                </a>
                <p>Giá: ${product.price} VNĐ</p>
            </div>
        </c:forEach>
    </div>

    <div class="pagination">
        <c:forEach begin="1" end="${endPage}" var="pageNumber">
            <a class="page-link ${pageNumber == currentPage ? 'page-link--active' : ''}"
               href="<c:url value='/product?page=${pageNumber}'/>">
               ${pageNumber}
            </a>
        </c:forEach>
    </div>
</body>
</html>