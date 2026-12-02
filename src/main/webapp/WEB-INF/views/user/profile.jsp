<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Thông tin cá nhân"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<section class="wrap checkout-wrap">
  <nav class="crumbs mb-4" aria-label="Breadcrumb">
    <a href="${pageContext.request.contextPath}/home">Trang chủ</a> /
    <span>Thông tin cá nhân</span>
  </nav>

  <div class="row justify-content-center">
    <div class="col-lg-8 col-xl-7">
      <div class="mb-4">
        <span class="eyebrow">Tài khoản của bạn</span>
        <h1 class="h2 mb-2">Thông tin cá nhân</h1>
        <p class="text-muted mb-0">Cập nhật họ tên và email liên hệ của bạn.</p>
      </div>

      <c:if test="${not empty profileSuccess}">
        <div class="alert alert-success" role="status"><c:out value="${profileSuccess}"/></div>
      </c:if>
      <c:if test="${not empty profileError}">
        <div class="alert alert-danger" role="alert"><c:out value="${profileError}"/></div>
      </c:if>

      <form class="checkout-card" action="${pageContext.request.contextPath}/profile" method="post">
        <div class="mb-3">
          <label class="form-label fw-medium" for="username">Tên đăng nhập</label>
          <input class="form-control" id="username" type="text"
                 value="<c:out value='${sessionScope.account.username}'/>" readonly>
          <div class="form-text">Tên đăng nhập không thể thay đổi.</div>
        </div>

        <div class="mb-3">
          <label class="form-label fw-medium" for="fullName">Họ và tên</label>
          <input class="form-control" id="fullName" name="fullName" type="text"
                 value="<c:out value='${profileFullName}'/>" maxlength="100" autocomplete="name" required>
        </div>

        <div class="mb-4">
          <label class="form-label fw-medium" for="email">Email</label>
          <input class="form-control" id="email" name="email" type="email"
                 value="<c:out value='${profileEmail}'/>" maxlength="100" autocomplete="email" required>
        </div>

        <div class="d-flex flex-wrap gap-2">
          <button class="btn btn--ember" type="submit">Lưu thay đổi</button>
          <a class="btn btn--line" href="${pageContext.request.contextPath}/orders">Theo dõi đơn hàng</a>
        </div>
      </form>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
