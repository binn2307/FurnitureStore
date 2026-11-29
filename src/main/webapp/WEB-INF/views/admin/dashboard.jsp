<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Admin Dashboard"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<section class="wrap" style="padding: 48px 0;">
  <h1>Chào mừng Quản trị viên (ADMIN)</h1>
  <p>Xin chào, <strong><c:out value="${sessionScope.account.fullName}"/></strong>.</p>
  <div style="margin-top: 24px;">
    <a class="btn btn--line" href="${pageContext.request.contextPath}/home">Về trang chủ</a>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
