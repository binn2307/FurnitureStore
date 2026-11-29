<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Register"/>
<%@ include file="/WEB-INF/views/common/header-login.jsp" %>

<section class="vh-100">
  <div class="container-fluid">
    <div class="row">
      <div class="col-sm-6 text-black">

        <div class="d-flex align-items-center h-custom-2 px-5 ms-xl-4 mt-4">

          <form action="${pageContext.request.contextPath}/register" method="post" style="width: 23rem;">

            <h3 class="fw-normal mb-3 pb-2" style="letter-spacing: 1px;">Register</h3>

            <c:if test="${not empty error}">
              <div class="alert alert-danger py-2 mb-3" role="alert">
                ${error}
              </div>
            </c:if>

            <div class="form-outline mb-3">
              <input type="text" id="regUsername" name="username" value="${param.username}"
                     class="form-control" required />
              <label class="form-label" for="regUsername">Username</label>
            </div>

            <div class="form-outline mb-3">
              <input type="text" id="regFullName" name="fullName" value="${param.fullName}"
                     class="form-control" required />
              <label class="form-label" for="regFullName">Full Name</label>
            </div>

            <div class="form-outline mb-3">
              <input type="email" id="regEmail" name="email" value="${param.email}"
                     class="form-control" required />
              <label class="form-label" for="regEmail">Email address</label>
            </div>

            <div class="form-outline mb-3">
              <input type="password" id="regPassword" name="password"
                     class="form-control" required />
              <label class="form-label" for="regPassword">Password</label>
            </div>

            <div class="form-outline mb-3">
              <input type="password" id="regConfirm" name="confirmPassword"
                     class="form-control" required />
              <label class="form-label" for="regConfirm">Confirm Password</label>
            </div>

            <div class="pt-1 mb-3">
              <button class="btn btn-info btn-lg btn-block" type="submit">Register</button>
            </div>

            <p>Already have an account?
              <a href="${pageContext.request.contextPath}/login" class="link-info">Login here</a>
            </p>

          </form>

        </div>

      </div>
      <div class="col-sm-6 px-0 d-none d-sm-block">
        <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/img3.webp"
          alt="Register image" class="w-100 vh-100" style="object-fit: cover; object-position: left;">
      </div>
    </div>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer-login.jsp" %>