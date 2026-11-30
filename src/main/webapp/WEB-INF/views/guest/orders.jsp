<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Theo dõi đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<div class="wrap checkout-wrap">
  <nav class="crumbs" aria-label="Breadcrumb">
    <a href="${pageContext.request.contextPath}/home">Trang chủ</a> /
    <span>Theo dõi đơn hàng</span>
  </nav>

  <div class="d-flex flex-wrap align-items-end justify-content-between gap-2 mb-4">
    <div>
      <span class="eyebrow">Lịch sử mua sắm</span>
      <h1 class="h2 mb-0">Đơn hàng của bạn</h1>
    </div>
    <a href="${pageContext.request.contextPath}/home#shop" class="btn btn--line btn--sm">
      Tiếp tục mua sắm
    </a>
  </div>

  <c:choose>
    <c:when test="${empty sessionScope.myOrders}">
      <div class="checkout-card text-center py-5">
        <div class="mb-3 text-muted">
          <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/>
            <path d="M3 6h18"/>
            <path d="M16 10a4 4 0 0 1-8 0"/>
          </svg>
        </div>
        <h2 class="h5 mb-2">Bạn chưa có đơn hàng nào</h2>
        <p class="text-muted mb-4">Hãy chọn cho tổ ấm những món nội thất phù hợp và tiến hành đặt hàng.</p>
        <a href="${pageContext.request.contextPath}/home#shop" class="btn btn--ember">Khám phá sản phẩm</a>
      </div>
    </c:when>

    <c:otherwise>
      <div class="d-flex flex-column gap-4">
        <c:forEach var="ord" items="${sessionScope.myOrders}">
          <article class="checkout-card">
            <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 pb-3 mb-3" style="border-bottom: 1px solid #ece5d9;">
              <div>
                <span class="fw-bold" style="font-size: 1.05rem;">Đơn hàng #<c:out value="${ord.orderCode}"/></span>
                <span class="text-muted ms-2" style="font-size: 0.88rem;">Đặt lúc <c:out value="${ord.createdAt}"/></span>
              </div>
              <span class="badge rounded-pill px-3 py-2" style="background: #faece8; color: #c2593f; font-size: 0.84rem;">
                <c:out value="${ord.status}"/>
              </span>
            </div>

            <!-- Tiến trình đơn hàng -->
            <div class="row g-2 text-center mb-4" style="font-size: 0.84rem;">
              <div class="col-3">
                <div class="p-2 rounded-3 fw-semibold" style="background: #eaf1ec; color: #466552;">1. Đã đặt hàng</div>
              </div>
              <div class="col-3">
                <div class="p-2 rounded-3 fw-semibold" style="background: #faece8; color: #c2593f;">2. Đang chuẩn bị</div>
              </div>
              <div class="col-3">
                <div class="p-2 rounded-3 text-muted" style="background: #f5f1ea;">3. Đang giao</div>
              </div>
              <div class="col-3">
                <div class="p-2 rounded-3 text-muted" style="background: #f5f1ea;">4. Hoàn thành</div>
              </div>
            </div>

            <div class="row g-3" style="font-size: 0.94rem;">
              <div class="col-md-7">
                <div class="text-muted mb-1" style="font-size: 0.82rem; text-transform: uppercase; letter-spacing: 0.04em;">Sản phẩm</div>
                <div class="fw-medium mb-2"><c:out value="${ord.itemsSummary}"/></div>
                <div class="text-muted">
                  <strong>Người nhận:</strong> <c:out value="${ord.receiverName}"/> · <c:out value="${ord.phone}"/><br>
                  <strong>Địa chỉ:</strong> <c:out value="${ord.address}"/>
                </div>
              </div>
              <div class="col-md-5 text-md-end">
                <div class="text-muted mb-1" style="font-size: 0.82rem; text-transform: uppercase; letter-spacing: 0.04em;">Thanh toán</div>
                <div class="mb-2"><c:out value="${ord.paymentMethod}"/></div>
                <div class="fw-bold" style="font-size: 1.2rem; color: var(--walnut, #5c4333);">
                  Tổng tiền: <c:out value="${ord.totalDisplay}"/>
                </div>
              </div>
            </div>
          </article>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
