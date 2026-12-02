<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${pageTitle}</title>
  <meta name="description" content="Hearth is a furniture and home decor shop built on solid oak, natural wool and honest joinery. Shop sofas, lighting, tables and textiles for every room. Free Bootstrap 5 template by uiCookies.">

  <!-- Google Fonts: Fraunces (display) + Figtree (body) -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,500;0,9..144,600;0,9..144,700;1,9..144,500;1,9..144,600&family=Figtree:wght@400;500;600;700&display=swap" rel="stylesheet">

  <!-- Styles -->
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/vendor/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css?v=6">
</head>
<body>
  <a class="skip-link" href="#main">Skip to content</a>

  <!-- ===== announcement ===== -->
  <div class="announce">
    Miễn phí giao hàng cho đơn từ <strong>5.000.000 ₫</strong> · Ưu đãi mùa hè — giảm đến <strong>30%</strong>
  </div>

  <!-- ===== header ===== -->
  <header class="header" id="header">
    <div class="wrap header__bar">
      <a class="brand" href="${pageContext.request.contextPath}/home" aria-label="Hearth — Trang chủ">
        <span class="brand__mark" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3c2.5 3 3.5 5 3.5 7a3.5 3.5 0 0 1-7 0c0-.6.1-1.2.3-1.7C7 10 6 12 6 14a6 6 0 0 0 12 0c0-4-3-8-6-11Z"/></svg>
        </span>
        Hearth
      </a>

      <nav class="nav" id="nav" aria-label="Primary">
        <a href="${pageContext.request.contextPath}/home#categories">Không gian</a>
        <a href="${pageContext.request.contextPath}/home#shop">Sản phẩm</a>
        <a href="${pageContext.request.contextPath}/home#lookbook">Lookbook</a>
        <a href="${pageContext.request.contextPath}/home#craft">Chế tác</a>
        <a href="${pageContext.request.contextPath}/home#reviews">Đánh giá</a>
      </nav>

      <div class="header__tools">
        <div class="header-search" id="headerSearch">
          <form class="header-search__form" id="searchForm" action="${pageContext.request.contextPath}/home#shop" method="get">
            <input type="search" name="q" id="searchInput" class="header-search__input"
                   placeholder="Tìm sản phẩm..." autocomplete="off">
            <button class="icon-btn" type="submit" id="searchSubmit" aria-label="Tìm kiếm sản phẩm">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
            </button>
          </form>
        </div>

        <%-- Phân quyền hiển thị khu vực Tài khoản --%>
        <c:choose>
          <%-- 1. Chưa đăng nhập: bấm icon tài khoản để sang trang /login --%>
          <c:when test="${empty sessionScope.account}">
            <a class="icon-btn" href="${pageContext.request.contextPath}/login" aria-label="Your account" title="Đăng nhập">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-6 8-6s8 2 8 6"/></svg>
            </a>
          </c:when>

          <%-- 2. Đã đăng nhập: Dropdown tài khoản gọn gàng trên 1 hàng --%>
          <c:otherwise>
            <div class="dropdown">
              <button class="btn btn--line btn--sm dropdown-toggle account-pill" type="button" id="accountMenu"
                      data-bs-toggle="dropdown" aria-expanded="false">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-6 8-6s8 2 8 6"/></svg>
                <span class="account-pill__name"><c:out value="${empty sessionScope.account.fullName ? sessionScope.account.username : sessionScope.account.fullName}"/></span>
              </button>
              <ul class="dropdown-menu dropdown-menu-end shadow-sm" aria-labelledby="accountMenu">
                <li>
                  <span class="dropdown-item-text small text-muted">
                    Xin chào, <strong><c:out value="${sessionScope.account.fullName}"/></strong>
                  </span>
                </li>
                <li><hr class="dropdown-divider"></li>
                <li>
                  <a class="dropdown-item" href="${pageContext.request.contextPath}/orders">Theo dõi đơn hàng</a>
                </li>
                <li>
                  <a class="dropdown-item" href="${pageContext.request.contextPath}/profile">Thông tin cá nhân</a>
                </li>
                <c:if test="${sessionScope.account.role == 'USER'}">
                  <li>
                    <a class="dropdown-item" href="${pageContext.request.contextPath}/user/dashboard">Trang cá nhân</a>
                  </li>
                </c:if>
                <c:if test="${sessionScope.account.role == 'ADMIN'}">
                  <li>
                    <a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard">Trang quản trị</a>
                  </li>
                </c:if>
                <li><hr class="dropdown-divider"></li>
                <li>
                  <form action="${pageContext.request.contextPath}/logout" method="post" class="m-0">
                    <button type="submit" class="dropdown-item text-danger">Đăng xuất</button>
                  </form>
                </li>
              </ul>
            </div>
          </c:otherwise>
        </c:choose>

        <button class="icon-btn" type="button" id="cartOpen" aria-label="Open cart" aria-haspopup="dialog">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 8h12l-1 12H7L6 8Z"/><path d="M9 8a3 3 0 0 1 6 0"/></svg>
          <span class="cart-count" id="cartCount" aria-hidden="true">0</span>
        </button>
        <button class="nav-toggle" id="navToggle" type="button" aria-label="Open menu" aria-expanded="false" aria-controls="nav">
          <span></span><span></span><span></span>
        </button>
      </div>
    </div>
  </header>
  <div class="backdrop" id="backdrop"></div>

  <!-- ===== cart drawer ===== -->
  <aside class="cart" id="cart" role="dialog" aria-modal="true" aria-label="Shopping cart" aria-hidden="true">
    <div class="cart__head">
      <h2>Giỏ hàng của bạn</h2>
      <button class="icon-btn" type="button" id="cartClose" aria-label="Đóng giỏ hàng">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6 6 18"/></svg>
      </button>
    </div>
    <div class="cart__body" id="cartBody">
      <div class="cart__empty" id="cartEmpty">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 8h12l-1 12H7L6 8Z"/><path d="M9 8a3 3 0 0 1 6 0"/></svg>
        <p>Giỏ hàng đang trống.<br>Hãy chọn món nội thất bạn yêu thích.</p>
      </div>
    </div>
    <div class="cart__foot">
      <div class="cart__subtotal">
        <span class="lbl">Tạm tính</span>
        <span class="val" id="cartTotal">0 ₫</span>
      </div>
      <p class="cart__note">Phí vận chuyển được tính khi thanh toán. Miễn phí giao đơn từ 5.000.000 ₫.</p>
      <a href="${pageContext.request.contextPath}/checkout" class="btn btn--ember btn--block">
        Thanh toán
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14M13 6l6 6-6 6"/></svg>
      </a>
    </div>
  </aside>
  <main id="main">