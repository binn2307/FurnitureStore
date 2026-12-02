<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đăng nhập"/>
<%@ include file="/WEB-INF/views/common/header-login.jsp" %>

<section class="auth-section">
  <div class="container-fluid px-0">
    <div class="row g-0 min-vh-100">
      <div class="col-lg-6 auth-panel">
        <div class="auth-card">
          <a class="auth-brand" href="${pageContext.request.contextPath}/home">
            <span class="auth-brand__mark" aria-hidden="true">
              <svg viewBox="0 2 50 19" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3c2.5 3 3.5 5 3.5 7a3.5 3.5 0 0 1-7 0c0-.6.1-1.2.3-1.7C7 10 6 12 6 14a6 6 0 0 0 12 0c0-4-3-8-6-11Z"/></svg>
            </span>
            Hearth
          </a>

          <h1 class="auth-title">Đăng nhập</h1>
          <p class="auth-subtitle">Chào mừng bạn quay lại với Hearth Furniture.</p>

          <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 mb-3" role="alert">
              <c:out value="${error}"/>
            </div>
          </c:if>

          <c:if test="${not empty success}">
            <div class="alert alert-success py-2 mb-3" role="alert">
              <c:out value="${success}"/>
            </div>
          </c:if>

          <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="mb-3">
              <label class="form-label fw-medium" for="loginUsername">Tên đăng nhập</label>
              <input type="text" id="loginUsername" name="username" value="<c:out value='${param.username}'/>"
                     class="form-control" placeholder="Nhập tên đăng nhập" required autofocus>
            </div>

            <div class="mb-4">
              <label class="form-label fw-medium" for="loginPassword">Mật khẩu</label>
              <input type="password" id="loginPassword" name="password"
                     class="form-control" placeholder="Nhập mật khẩu" required>
            </div>

            <div class="mb-4">
              <button class="btn-auth" type="submit">Đăng nhập</button>
            </div>

            <p class="mb-2 text-muted">
              Chưa có tài khoản?
              <a href="${pageContext.request.contextPath}/register" class="auth-link">Đăng ký ngay</a>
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
        <img src="${pageContext.request.contextPath}/assets/images/showroom.jpg"
             alt="Không gian trưng bày nội thất Hearth">
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer-login.jsp" %>
