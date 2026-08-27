<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách Danh mục</title>
</head>
<body>
    <h2>Quản lý Danh mục</h2>
    <a href="<c:url value='/admin/category/add'/>">Thêm Danh mục Mới</a>
    <br><br>
    
    <table border="1" width="100%" cellPadding="8" cellSpacing="0">
        <thead>
            <tr bgcolor="#f2f2f2">
                <th>STT</th>
                <th>Hình ảnh</th>
                <th>Tên Danh mục</th>
                <th>Trạng thái</th>
                <th>Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${listcate}" var="cate" varStatus="STT">
                <tr>
                    <td align="center">${STT.index + 1}</td>
                    
                    <c:choose>
                        <c:when test="${not empty cate.images && fn:startsWith(cate.images, 'http')}">
                            <c:url value="${cate.images}" var="imgUrl" />
                        </c:when>
                        <c:otherwise>
                            <c:url value="/image?fname=${cate.images}" var="imgUrl" />
                        </c:otherwise>
                    </c:choose>
                    
                    <td align="center">
                        <img height="100" width="150" src="${imgUrl}" alt="${cate.categoryname}" 
                             onerror="this.src='https://via.placeholder.com/150x100?text=No+Image';" />
                    </td>
                    
                    <td>${cate.categoryname}</td>
                    
                    <td align="center">
                        <c:choose>
                            <c:when test="${cate.status == 1}">
                                <span style="color: green;">Hoạt động</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: red;">Khóa</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    
                    <td align="center">
                        <a href="<c:url value='/admin/category/edit?id=${cate.categoryid}'/>">Sửa</a> | 
                        <a href="<c:url value='/admin/category/delete?id=${cate.categoryid}'/>" 
                           onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?');">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
