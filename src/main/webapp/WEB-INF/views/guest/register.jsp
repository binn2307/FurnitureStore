<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đăng ký"/>
<%@ include file="/WEB-INF/views/common/header-login.jsp" %>

<section class="auth-section">
  <div class="container-fluid px-0">
    <div class="row g-0 min-vh-100">
      <div class="col-lg-6 auth-panel">
        <div class="auth-card">
          <a class="auth-brand" href="${pageContext.request.contextPath}/home">
            <span class="auth-brand__mark" aria-hidden="true">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3c2.5 3 3.5 5 3.5 7a3.5 3.5 0 0 1-7 0c0-.6.1-1.2.3-1.7C7 10 6 12 6 14a6 6 0 0 0 12 0c0-4-3-8-6-11Z"/></svg>
            </span>
            Hearth
          </a>

          <h1 class="auth-title">Tạo tài khoản</h1>
          <p class="auth-subtitle">Đăng ký để mua sắm và theo dõi đơn hàng dễ dàng hơn.</p>

          <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 mb-3" role="alert">
              <c:out value="${error}"/>
            </div>
          </c:if>

          <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="mb-3">
              <label class="form-label fw-medium" for="regUsername">Tên đăng nhập</label>
              <input type="text" id="regUsername" name="username" value="<c:out value='${param.username}'/>"
                     class="form-control" placeholder="VD: nguyenvana" required>
            </div>

            <div class="mb-3">
              <label class="form-label fw-medium" for="regFullName">Họ và tên</label>
              <input type="text" id="regFullName" name="fullName" value="<c:out value='${param.fullName}'/>"
                     class="form-control" placeholder="Nhập họ và tên" required>
            </div>

            <div class="mb-3">
              <label class="form-label fw-medium" for="regEmail">Email</label>
              <input type="email" id="regEmail" name="email" value="<c:out value='${param.email}'/>"
                     class="form-control" placeholder="you@email.com" required>
            </div>

            <div class="row g-2 mb-4">
              <div class="col-sm-6">
                <label class="form-label fw-medium" for="regPassword">Mật khẩu</label>
                <input type="password" id="regPassword" name="password"
                       class="form-control" placeholder="Tối thiểu 6 ký tự" required>
              </div>
              <div class="col-sm-6">
                <label class="form-label fw-medium" for="regConfirm">Xác nhận mật khẩu</label>
                <input type="password" id="regConfirm" name="confirmPassword"
                       class="form-control" placeholder="Nhập lại mật khẩu" required>
              </div>
            </div>

            <div class="mb-4">
              <button class="btn-auth" type="submit">Đăng ký tài khoản</button>
            </div>

            <p class="mb-2 text-muted">
              Đã có tài khoản?
              <a href="${pageContext.request.contextPath}/login" class="auth-link">Đăng nhập</a>
            </p>
            <p class="mb-0">
              <a href="${pageContext.request.contextPath}/home" class="text-muted text-decoration-none" style="font-size: 0.9rem;">
                ← Quay lại trang chủ
              </a>
            </p>
          </form>
        </div>
      </div>

      <div class="col-lg-6 d-none d-lg-block auth-cover">
        <img src="${pageContext.request.contextPath}/assets/images/cat-living.jpg"
             alt="Phòng khách nội thất Hearth">
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer-login.jsp" %>
