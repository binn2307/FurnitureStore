<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Thanh toán đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<div class="wrap checkout-wrap">
  <nav class="crumbs" aria-label="Breadcrumb">
    <a href="${pageContext.request.contextPath}/home">Trang chủ</a> /
    <span>Thanh toán</span>
  </nav>

  <c:choose>
    <%-- Trạng thái đặt hàng thành công --%>
    <c:when test="${orderSuccess}">
      <div class="checkout-success">
        <div class="mb-3" style="color: #5c7a67;">
          <svg width="56" height="56" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
            <polyline points="22 4 12 14.01 9 11.01"/>
          </svg>
        </div>
        <h1 class="h3 mb-2">Đặt hàng thành công!</h1>
        <p class="text-muted mb-4">
          Cảm ơn <strong><c:out value="${receiverName}"/></strong> đã mua sắm tại Hearth Furniture.<br>
          Mã đơn hàng của bạn là <strong>#<c:out value="${orderCode}"/></strong>.
        </p>

        <div class="text-start p-3 rounded-3 mb-4" style="background: #faf8f4; border: 1px solid #e7e1d6; font-size: 0.94rem;">
          <div class="mb-1"><strong>Người nhận:</strong> <c:out value="${receiverName}"/></div>
          <div class="mb-1"><strong>Số điện thoại:</strong> <c:out value="${phone}"/></div>
          <div class="mb-1"><strong>Địa chỉ giao hàng:</strong> <c:out value="${address}"/></div>
          <div><strong>Phương thức thanh toán:</strong> <c:out value="${paymentMethod}"/></div>
        </div>

        <div class="d-flex flex-wrap justify-content-center gap-2">
          <a href="${pageContext.request.contextPath}/orders" class="btn btn--ember">
            Theo dõi đơn hàng
          </a>
          <a href="${pageContext.request.contextPath}/home#shop" class="btn btn--line">
            Tiếp tục mua sắm
          </a>
        </div>
      </div>

      <script>
        try { localStorage.removeItem('hearth-cart-v1'); } catch (e) {}
      </script>
    </c:when>

    <%-- Giao diện điền thông tin & tóm tắt giỏ hàng --%>
    <c:otherwise>
      <div class="mb-4">
        <span class="eyebrow">Hoàn tất đơn hàng</span>
        <h1 class="h2 mb-0">Thông tin thanh toán</h1>
      </div>

      <c:if test="${not empty checkoutError}">
        <div class="alert alert-danger mb-4" role="alert">
          <c:out value="${checkoutError}"/>
        </div>
      </c:if>

      <div class="checkout-grid">
        <!-- Cột trái: Form thông tin nhận hàng -->
        <form class="checkout-card" id="checkoutForm" action="${pageContext.request.contextPath}/checkout" method="post">
          <h2>1. Thông tin giao hàng</h2>

          <div class="row g-3 mb-3">
            <div class="col-md-6">
              <label class="form-label fw-medium" for="receiverName">Họ và tên người nhận</label>
              <input type="text" class="form-control" id="receiverName" name="receiverName"
                     value="<c:out value='${empty param.receiverName ? sessionScope.account.fullName : param.receiverName}'/>"
                     placeholder="Nguyễn Văn A" required>
            </div>
            <div class="col-md-6">
              <label class="form-label fw-medium" for="phone">Số điện thoại</label>
              <input type="tel" class="form-control" id="phone" name="phone"
                     value="<c:out value='${param.phone}'/>"
                     placeholder="09xx xxx xxx" required>
            </div>
          </div>

          <div class="mb-3">
            <label class="form-label fw-medium" for="email">Email nhận thông báo</label>
            <input type="email" class="form-control" id="email" name="email"
                   value="<c:out value='${empty param.email ? sessionScope.account.email : param.email}'/>"
                   placeholder="you@email.com">
          </div>

          <div class="mb-3">
            <label class="form-label fw-medium" for="address">Địa chỉ giao hàng chi tiết</label>
            <input type="text" class="form-control" id="address" name="address"
                   value="<c:out value='${param.address}'/>"
                   placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/thành phố" required>
          </div>

          <div class="mb-4">
            <label class="form-label fw-medium" for="note">Ghi chú đơn hàng (tùy chọn)</label>
            <textarea class="form-control" id="note" name="note" rows="2" style="min-height: 76px;"
                      placeholder="VD: Giao hàng vào cuối tuần, gọi trước khi giao..."><c:out value="${param.note}"/></textarea>
          </div>

          <h2 class="mt-4">2. Phương thức thanh toán</h2>
          <div class="d-flex flex-column gap-2 mb-4">
            <label class="pay-option">
              <input type="radio" name="paymentMethod" value="Thanh toán khi nhận hàng (COD)" checked>
              <div>
                <div class="fw-semibold">Thanh toán khi nhận hàng (COD)</div>
                <div class="text-muted" style="font-size: 0.85rem;">Kiểm tra hàng trước khi thanh toán cho nhân viên giao hàng.</div>
              </div>
            </label>

            <label class="pay-option">
              <input type="radio" name="paymentMethod" value="Chuyển khoản ngân hàng">
              <div>
                <div class="fw-semibold">Chuyển khoản ngân hàng</div>
                <div class="text-muted" style="font-size: 0.85rem;">Chuyển khoản nhanh qua mã QR VietQR sau khi xác nhận đơn.</div>
              </div>
            </label>

            <label class="pay-option">
              <input type="radio" name="paymentMethod" value="Ví điện tử MoMo / VNPAY">
              <div>
                <div class="fw-semibold">Ví điện tử MoMo / VNPAY</div>
                <div class="text-muted" style="font-size: 0.85rem;">Thanh toán trực tuyến nhanh chóng và an toàn.</div>
              </div>
            </label>
          </div>

          <input type="hidden" name="cartPayload" id="cartPayload" value="">
          <input type="hidden" name="orderSummary" id="orderSummary" value="">
          <input type="hidden" name="orderTotal" id="orderTotal" value="">

          <button type="submit" class="btn btn--ember btn--block" id="btnSubmitOrder">
            Xác nhận đặt hàng
          </button>
        </form>

        <!-- Cột phải: Tóm tắt giỏ hàng -->
        <aside class="checkout-card checkout-card--summary" aria-label="Tóm tắt đơn hàng">
          <h2>Đơn hàng của bạn</h2>

          <div id="checkoutEmpty" class="text-center py-4 d-none">
            <p class="text-muted mb-3">Giỏ hàng của bạn đang trống.</p>
            <a href="${pageContext.request.contextPath}/home#shop" class="btn btn--line btn--sm">
              ← Quay lại chọn sản phẩm
            </a>
          </div>

          <div class="checkout-items" id="checkoutItems"></div>

          <div class="checkout-totals" id="checkoutTotals">
            <div class="checkout-totals__row">
              <span>Tạm tính</span>
              <span id="coSubtotal">0 ₫</span>
            </div>
            <div class="checkout-totals__row">
              <span>Phí vận chuyển</span>
              <span id="coShipping">0 ₫</span>
            </div>
            <div class="checkout-totals__row checkout-totals__total">
              <span>Tổng cộng</span>
              <span id="coTotal">0 ₫</span>
            </div>
          </div>
        </aside>
      </div>

      <script>
        (function () {
          var KEY = 'hearth-cart-v1';
          var items = [];
          try {
            items = JSON.parse(localStorage.getItem(KEY)) || [];
            if (!Array.isArray(items)) items = [];
          } catch (e) { items = []; }

          var itemsEl = document.getElementById('checkoutItems');
          var emptyEl = document.getElementById('checkoutEmpty');
          var totalsEl = document.getElementById('checkoutTotals');
          var submitBtn = document.getElementById('btnSubmitOrder');
          var payloadEl = document.getElementById('cartPayload');

          function money(n) {
            return Number(n).toLocaleString('vi-VN') + ' ₫';
          }

          if (items.length === 0) {
            emptyEl.classList.remove('d-none');
            totalsEl.classList.add('d-none');
            if (submitBtn) submitBtn.disabled = true;
            return;
          }

          var subtotal = 0;
          itemsEl.innerHTML = items.map(function (it) {
            var lineTotal = Number(it.price) * Number(it.qty);
            subtotal += lineTotal;
            return '<div class="checkout-item">' +
              '<img class="checkout-item__img" src="' + it.img + '" alt="">' +
              '<div class="checkout-item__info">' +
                '<div class="checkout-item__name">' + it.name + '</div>' +
                '<div class="checkout-item__qty">Số lượng: ' + it.qty + '</div>' +
              '</div>' +
              '<div class="checkout-item__price">' + money(lineTotal) + '</div>' +
            '</div>';
          }).join('');

          var shipping = subtotal >= 5000000 ? 0 : 150000;
          var total = subtotal + shipping;

          document.getElementById('coSubtotal').textContent = money(subtotal);
          document.getElementById('coShipping').textContent = shipping === 0 ? 'Miễn phí' : money(shipping);
          document.getElementById('coTotal').textContent = money(total);
          if (payloadEl) payloadEl.value = JSON.stringify(items);

          var summaryEl = document.getElementById('orderSummary');
          var totalInputEl = document.getElementById('orderTotal');
          if (summaryEl) {
            summaryEl.value = items.map(function (it) {
              return it.name + ' (×' + it.qty + ')';
            }).join(', ');
          }
          if (totalInputEl) totalInputEl.value = money(total);
        })();
      </script>
    </c:otherwise>
  </c:choose>
</div>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
