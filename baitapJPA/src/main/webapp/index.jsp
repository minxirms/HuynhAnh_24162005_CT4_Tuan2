<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<title>Trang Chủ</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
</head>
<body>

	<div class="container" style="margin-top: 50px;">
		<div class="jumbotron text-center">
			<c:choose>
				<c:when test="${empty sessionScope.account}">
					<h2 class="text-danger">Bạn chưa đăng nhập!</h2>
					<p>Vui lòng đăng nhập để truy cập vào trang này.</p>

					<div style="margin-top: 20px;">
						<a href="${pageContext.request.contextPath}/login"
							class="btn btn-primary" style="margin-right: 8px;">Đăng Nhập</a>
						<a href="${pageContext.request.contextPath}/register"
							class="btn btn-success">Đăng Ký</a>
					</div>
				</c:when>

				<c:otherwise>
					<h2 class="text-success">Xin chào,
						${sessionScope.account.userName}!</h2>
					<p>Bạn đã đăng nhập thành công vào hệ thống.</p>

					<div style="margin-top: 20px;">
						<a href="${pageContext.request.contextPath}/home"
							class="btn btn-primary" style="margin-right: 8px;">Vào Trang
							Chủ</a> <a href="${pageContext.request.contextPath}/logout"
							class="btn btn-danger">Đăng Xuất</a>
					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</div>

</body>
</html>
