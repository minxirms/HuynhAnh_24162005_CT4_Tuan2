<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cập nhật Danh mục</title>
</head>
<body>
    <h2>Chỉnh sửa Danh mục</h2>
    <form action="<c:url value='/admin/category/update'/>" method="post" enctype="multipart/form-data">
        
        <!-- Khóa chính giấu ngầm -->
        <input type="hidden" name="categoryid" value="${cate.categoryid}">

        <label for="categoryname"><b>Tên Danh mục:</b></label><br>
        <input type="text" id="categoryname" name="categoryname" value="${cate.categoryname}" required style="width: 300px;"><br><br>

        <label for="images"><b>Link ảnh (URL):</b></label><br>
        <input type="text" id="images" name="images" value="${cate.images}" style="width: 300px;"><br><br>

        <label><b>Ảnh hiện tại:</b></label><br>
        <c:choose>
            <c:when test="${not empty cate.images && fn:startsWith(cate.images, 'http')}">
                <c:url value="${cate.images}" var="imgUrl" />
            </c:when>
            <c:otherwise>
                <c:url value="/image?fname=${cate.images}" var="imgUrl" />
            </c:otherwise>
        </c:choose>
        <img height="120" width="180" src="${imgUrl}" alt="Current Image" /><br><br>

        <label for="images1"><b>Chọn ảnh mới (Nếu muốn thay đổi):</b></label><br>
        <input type="file" id="images1" name="images1" accept="image/*"><br><br>

        <label><b>Trạng thái:</b></label><br>
        <input type="radio" id="ston" name="status" value="1" ${cate.status == 1 ? 'checked' : ''}>
        <label for="ston">Hoạt động</label>
        <input type="radio" id="stoff" name="status" value="0" ${cate.status != 1 ? 'checked' : ''}>
        <label for="stoff">Khóa</label>
        <br><br>

        <input type="submit" value="Cập nhật">
        <a href="<c:url value='/admin/categories'/>">Hủy bỏ</a>
    </form>
</body>
</html>
