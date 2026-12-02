<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="${empty product.name ? 'Thông tin sản phẩm' : product.name}"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>
<div class="wrap">
      <nav class="crumbs" aria-label="Breadcrumb">
        <a href="${pageContext.request.contextPath}/home">Trang chủ</a> /
        <a href="${pageContext.request.contextPath}/home#shop">
          <c:out value="${empty product.categoryName ? 'Sản phẩm' : product.categoryName}"/>
        </a> /
        <span><c:out value="${product.name}"/></span>
      </nav>
    </div>

    <!-- ===== product detail ===== -->
    <section class="wrap pdp" aria-labelledby="pdp-h">
      <!-- gallery -->
      <div class="gallery">
        <div class="gallery__main">
          <span class="gallery__badge">Nổi bật</span>
          <c:choose>
            <c:when test="${not empty product.image}">
              <img src="${pageContext.request.contextPath}/assets/images/${product.image}"
                   alt="<c:out value="${product.name}"/>" id="galleryMain" width="1200" height="1200">
            </c:when>
            <c:otherwise>
              <img src="${pageContext.request.contextPath}/assets/images/pd-1.jpg"
                   alt="<c:out value="${product.name}"/>" id="galleryMain" width="1200" height="1200">
            </c:otherwise>
          </c:choose>
        </div>
        <div class="gallery__thumbs" role="group" aria-label="Product images">
          <c:set var="mainImg" value="${empty product.image ? 'pd-1.jpg' : product.image}"/>
          <button class="gallery__thumb is-active" type="button" data-full="${pageContext.request.contextPath}/assets/images/${mainImg}" aria-label="Ảnh chính sản phẩm"><img src="${pageContext.request.contextPath}/assets/images/${mainImg}" alt="<c:out value='${product.name}'/>"></button>
          <button class="gallery__thumb" type="button" data-full="${pageContext.request.contextPath}/assets/images/pd-2.jpg" aria-label="Góc nghiêng"><img src="${pageContext.request.contextPath}/assets/images/pd-2.jpg" alt="Góc nghiêng sản phẩm"></button>
          <button class="gallery__thumb" type="button" data-full="${pageContext.request.contextPath}/assets/images/pd-3.jpg" aria-label="Không gian bài trí"><img src="${pageContext.request.contextPath}/assets/images/pd-3.jpg" alt="Không gian bài trí"></button>
          <button class="gallery__thumb" type="button" data-full="${pageContext.request.contextPath}/assets/images/pd-4.jpg" aria-label="Chi tiết chất liệu"><img src="${pageContext.request.contextPath}/assets/images/pd-4.jpg" alt="Chi tiết chất liệu"></button>
        </div>
      </div>

      <!-- info -->
      <div class="pdp__info">
        <span class="pdp__eyebrow">
          <c:out value="${empty product.categoryName ? 'Furniture' : product.categoryName}"/>
        </span>
        <h1 id="pdp-h"><c:out value="${product.name}"/></h1>
        <div class="pdp__rating">
          <span class="stars" aria-hidden="true">
            <svg viewBox="0 0 24 24"><path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z"/></svg><svg viewBox="0 0 24 24"><path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z"/></svg><svg viewBox="0 0 24 24"><path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z"/></svg><svg viewBox="0 0 24 24"><path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z"/></svg><svg viewBox="0 0 24 24"><path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z"/></svg>
          </span>
          <span>4.9 · <a href="#" style="color:var(--walnut);text-decoration:underline;">412 đánh giá</a></span>
        </div>
        <div class="pdp__price"><fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫</div>
        <p class="pdp__desc"><c:out value="${product.description}"/></p>

        <!-- fabric options -->
        <div class="opt">
          <div class="opt__label"><span>Chất liệu</span><span class="cur" id="curFabric">Nỉ yến mạch</span></div>
          <div class="swatches" id="swatches" role="group" aria-label="Chọn chất liệu">
            <button class="swatch is-active" type="button" style="background:#D8CBB2" data-name="Nỉ yến mạch" aria-label="Nỉ yến mạch" aria-pressed="true"></button>
            <button class="swatch" type="button" style="background:#B98B6E" data-name="Vải lanh nâu đất" aria-label="Vải lanh nâu đất" aria-pressed="false"></button>
            <button class="swatch" type="button" style="background:#6E7A5E" data-name="Nỉ xanh rêu" aria-label="Nỉ xanh rêu" aria-pressed="false"></button>
            <button class="swatch" type="button" style="background:#4A4643" data-name="Nỉ xám than" aria-label="Nỉ xám than" aria-pressed="false"></button>
          </div>
        </div>

        <!-- size options -->
        <div class="opt">
          <div class="opt__label"><span>Kích thước</span><span class="cur" id="curSize">Tiêu chuẩn</span></div>
          <div class="sizes" id="sizes" role="group" aria-label="Chọn kích thước">
            <button class="size is-active" type="button" data-name="Tiêu chuẩn" aria-pressed="true">Tiêu chuẩn</button>
            <button class="size" type="button" data-name="Cỡ lớn" aria-pressed="false">Cỡ lớn</button>
            <button class="size" type="button" data-name="Đặc biệt" aria-pressed="false">Đặc biệt</button>
          </div>
        </div>

        <!-- buy -->
        <div class="pdp__buy">
          <div class="qty qty--lg" aria-label="Quantity">
            <button type="button" id="qtyMinus" aria-label="Decrease quantity">−</button>
            <span id="qtyVal">1</span>
            <button type="button" id="qtyPlus" aria-label="Increase quantity">+</button>
          </div>
          <button class="btn btn--ember" type="button" id="pdpAdd"
                  data-id="${product.id}" data-name="<c:out value="${product.name}"/>"
                  data-price="${product.price}"
                  data-img="${pageContext.request.contextPath}/assets/images/${empty product.image ? 'pd-1.jpg' : product.image}">
            Thêm vào giỏ · <fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 8h12l-1 12H7L6 8Z"/><path d="M9 8a3 3 0 0 1 6 0"/></svg>
          </button>
        </div>

        <ul class="pdp__assure">
          <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 7h11v9H3z"/><path d="M14 10h4l3 3v3h-7z"/><circle cx="7" cy="18" r="2"/><circle cx="17" cy="18" r="2"/></svg> Giao hàng miễn phí cho đơn từ 5.000.000 ₫</li>
          <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M9 12l2 2 4-4"/><path d="M12 3l7 3v5c0 4.5-3 8-7 10-4-2-7-5.5-7-10V6l7-3Z"/></svg> Dùng thử 100 ngày &amp; bảo hành khung gỗ 10 năm</li>
          <li><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 7c4-3 12-3 16 0M4 12c4-3 12-3 16 0M4 17c4-3 12-3 16 0"/></svg> Đặt 5 mẫu vải miễn phí trước khi quyết định</li>
        </ul>
      </div>
    </section>

    <!-- ===== specs + description ===== -->
    <section class="section--tight wrap" aria-labelledby="spec-h">
      <div class="section-head"><span class="eyebrow">Thông số chi tiết</span><h2 id="spec-h" style="font-size:clamp(1.7rem,3.5vw,2.4rem)">Chất liệu &amp; Hoàn thiện</h2></div>
      <dl class="specs">
        <div><dt>Khung gỗ</dt><dd>Gỗ sồi tự nhiên chuẩn FSC</dd></div>
        <div><dt>Đệm ngồi</dt><dd>Mút cao cấp bọc lông vũ</dd></div>
        <div><dt>Bề mặt bọc</dt><dd>Vải nỉ len tự nhiên</dd></div>
        <div><dt>Lắp đặt</dt><dd>Hỗ trợ lắp đặt tại nhà</dd></div>
        <div><dt>Bảo hành</dt><dd>10 năm khung gỗ</dd></div>
        <div><dt>Xuất xứ</dt><dd>Chế tác tại xưởng Hearth</dd></div>
      </dl>
    </section>

    <!-- ===== newsletter reuse ===== -->
    <section class="section--tight wrap" aria-labelledby="news-h">
      <div class="news">
        <div class="news__grid">
          <div>
            <span class="eyebrow" style="color:#fff">Bản tin Hearth</span>
            <h2 id="news-h">Nhận ưu đãi 10% cho đơn hàng đầu tiên</h2>
            <p>Cập nhật sản phẩm mới, gợi ý bài trí không gian và thông tin khuyến mãi sớm nhất.</p>
          </div>
          <div>
            <form class="news__form" id="newsForm" novalidate>
              <label class="sr-only" for="newsEmail">Địa chỉ email</label>
              <input type="email" id="newsEmail" name="email" placeholder="email@cuaban.com" autocomplete="email" required>
              <button class="btn btn--walnut" type="submit">Nhận ưu đãi 10%</button>
            </form>
            <p class="news__msg" id="newsMsg" role="status" aria-live="polite"></p>
            <p class="news__fine">Bằng việc đăng ký, bạn đồng ý với chính sách bảo mật của chúng tôi.</p>
          </div>
        </div>
      </div>
    </section>

  <%@ include file="/WEB-INF/views/common/footer.jsp" %>