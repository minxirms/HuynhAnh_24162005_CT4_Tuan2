<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<div class="topbar" style="background-color: #f8f9fa; padding: 10px; margin-bottom: 15px;">
    <c:choose>
        <%-- Khi chưa đăng nhập --%>
        <c:when test="${empty sessionScope.account}">
            <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
            |
            <a href="${pageContext.request.contextPath}/register">Đăng ký</a>
        </c:when>

        <%-- Khi đã đăng nhập thành công --%>
        <c:otherwise>
            <span>Chào, <strong>${sessionScope.account.fullName}</strong></span>
            |
            <a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
        </c:otherwise>
    </c:choose>
</div>
