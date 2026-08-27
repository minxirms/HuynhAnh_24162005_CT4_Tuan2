<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm mới Danh mục</title>
</head>
<body>
    <h2>Thêm Danh mục Mới</h2>
    <form action="<c:url value='/admin/category/insert'/>" method="post" enctype="multipart/form-data">
        
        <label for="categoryname"><b>Tên Danh mục:</b></label><br>
        <input type="text" id="categoryname" name="categoryname" required style="width: 300px;"><br><br>

        <label for="images"><b>Link ảnh trực tuyến (URL):</b></label><br>
        <input type="text" id="images" name="images" placeholder="https://..." style="width: 300px;"><br><br>

        <label for="images1"><b>Tải ảnh lên từ máy:</b></label><br>
        <input type="file" id="images1" name="images1" accept="image/*"><br><br>

        <label><b>Trạng thái:</b></label><br>
        <input type="radio" id="ston" name="status" value="1" checked>
        <label for="ston">Hoạt động</label>
        <input type="radio" id="stoff" name="status" value="0">
        <label for="stoff">Khóa</label>
        <br><br>

        <input type="submit" value="Lưu thông tin">
        <a href="<c:url value='/admin/categories'/>">Hủy bỏ</a>
    </form>
</body>
</html>
