<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Danh Mục</title>
    <style>
        table { border-collapse: collapse; width: 100%; margin-top: 10px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        .category-image { width: 80px; height: 80px; }
    </style>
</head>
<body>
    <h2>Quản Lý Danh Mục</h2>
    <a href="<c:url value='/admin/category/add'/>">Thêm danh mục mới</a>
    <br/><br/>
    <table>
        <tr>
            <th>ID</th>
            <th>Tên Danh Mục</th>
            <th>Hình Ảnh</th>
            <th>Trạng Thái</th>
            <th>Thao Tác</th>
        </tr>
        <c:forEach items="${listcate}" var="category">
            <tr>
                <td>${category.categoryid}</td>
                <td>${category.categoryname}</td>
                <td>
                    <c:if test="${category.images != null}">
                        <img class="category-image" src="<c:url value='/image?fname=${category.images}'/>" alt="${category.categoryname}"/>
                    </c:if>
                </td>
                <td>${category.status == 1 ? "Hoạt động" : "Khóa"}</td>
                <td>
                    <a href="<c:url value='/admin/category/edit?id=${category.categoryid}'/>">Sửa</a> |
                    <a href="<c:url value='/admin/category/delete?id=${category.categoryid}'/>" onclick="return confirm('Bạn chắc chắn muốn xóa?')">Xóa</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>