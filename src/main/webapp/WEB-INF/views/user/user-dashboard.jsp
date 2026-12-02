<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <c:set var="pageTitle" value="Trang chủ" />
    <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
      <%@ include file="/WEB-INF/views/common/header.jsp" %>

        <span id="top"></span>
        <!-- ===== hero ===== -->
        <section class="hero wrap" aria-label="Bộ sưu tập nổi bật">
          <div class="hero__grid">
            <div class="hero__copy" data-reveal>
              <span class="eyebrow">Mới · Bộ sưu tập Alder</span>
              <h1>Nội thất sinh ra để <em>gắn bó</em>.</h1>
              <p class="hero__lead">Khung gỗ sồi tự nhiên, vải nỉ len mềm mại và kỹ nghệ mộc tinh xảo — những món đồ
                bền đẹp theo năm tháng thay vì xuống cấp chỉ sau một mùa.</p>
              <div class="hero__actions">
                <a href="#shop" class="btn btn--ember">
                  Khám phá bộ sưu tập
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
                    stroke-linejoin="round" aria-hidden="true">
                    <path d="M5 12h14M13 6l6 6-6 6" />
                  </svg>
                </a>
                <a href="#craft" class="btn btn--line">Quy trình chế tác</a>
              </div>
              <div class="hero__trust">
                <div><b>25k+</b><span>ngôi nhà tin dùng</span></div>
                <div><b>4.9/5</b><span>từ 3.100 đánh giá</span></div>
                <div><b>10&nbsp;năm</b><span>bảo hành khung gỗ</span></div>
              </div>
            </div>

            <div class="hero__art" data-reveal data-delay="2">
              <span class="hero__badge">Bán chạy</span>
              <div class="hero__frame">
                <img src="${pageContext.request.contextPath}/assets/images/hero.jpg"
                  alt="Phòng khách ngập nắng với sofa khung gỗ sồi và đèn đứng"
                  width="1600" height="1000">
              </div>
              <div class="hero__card">
                <img src="${pageContext.request.contextPath}/assets/images/prod-sofa.jpg"
                  alt="Sofa Alder 2 chỗ bọc vải nỉ" width="56" height="56">
                <div>
                  <span class="k">Nổi bật</span>
                  <span class="t">Sofa Alder 2 Chỗ</span>
                  <span class="p">12.500.000 ₫</span>
                </div>
              </div>
            </div>
          </div>
        </section>

        <!-- ===== trust strip ===== -->
        <div class="brandstrip">
          <div class="wrap">
            <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"
                stroke-linejoin="round" aria-hidden="true">
                <path d="M3 7h11v9H3z" />
                <path d="M14 10h4l3 3v3h-7z" />
                <circle cx="7" cy="18" r="2" />
                <circle cx="17" cy="18" r="2" />
              </svg> Giao hàng tiêu chuẩn xanh</span>
            <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"
                stroke-linejoin="round" aria-hidden="true">
                <path d="M12 3l7 3v5c0 4.5-3 8-7 10-4-2-7-5.5-7-10V6l7-3Z" />
                <path d="m9 12 2 2 4-4" />
              </svg> Bảo hành khung 10 năm</span>
            <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"
                stroke-linejoin="round" aria-hidden="true">
                <path d="M12 3c2 4 6 6 6 11a6 6 0 0 1-12 0c0-3 1-4 2-6" />
              </svg> Gỗ đạt chuẩn FSC</span>
            <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"
                stroke-linejoin="round" aria-hidden="true">
                <path d="M4 12l4 4 12-12" />
                <path d="M4 19h16" />
              </svg> Dùng thử 100 ngày</span>
          </div>
        </div>

        <!-- ===== room categories ===== -->
        <section class="section wrap" id="categories" aria-labelledby="cat-h">
          <div class="section-head--between">
            <div>
              <span class="eyebrow">Mua theo không gian</span>
              <h2 id="cat-h">Bắt đầu từ căn phòng của bạn</h2>
            </div>
            <a href="#shop" class="textlink">Xem tất cả
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
                stroke-linejoin="round" aria-hidden="true">
                <path d="M5 12h14M13 6l6 6-6 6" />
              </svg>
            </a>
          </div>
          <div class="cats">
            <a class="cat" href="#shop" data-reveal>
              <img src="${pageContext.request.contextPath}/assets/images/cat-living.jpg"
                alt="Phòng khách với sofa gỗ sồi và gối tựa" width="900" height="1120">
              <div class="cat__body">
                <span class="cat__count">64 sản phẩm</span>
                <h3>Phòng khách</h3>
                <span class="cat__link">Xem phòng khách
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                    stroke-linejoin="round" aria-hidden="true">
                    <path d="M5 12h14M13 6l6 6-6 6" />
                  </svg>
                </span>
              </div>
            </a>
            <a class="cat" href="#shop" data-reveal data-delay="1">
              <img src="${pageContext.request.contextPath}/assets/images/cat-bedroom.jpg"
                alt="Phòng ngủ nhẹ nhàng với giường gỗ và đèn đầu giường" width="900" height="1120">
              <div class="cat__body">
                <span class="cat__count">38 sản phẩm</span>
                <h3>Phòng ngủ</h3>
                <span class="cat__link">Xem phòng ngủ
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                    stroke-linejoin="round" aria-hidden="true">
                    <path d="M5 12h14M13 6l6 6-6 6" />
                  </svg>
                </span>
              </div>
            </a>
            <a class="cat" href="#shop" data-reveal data-delay="2">
              <img src="${pageContext.request.contextPath}/assets/images/cat-dining.jpg"
                alt="Phòng ăn với bàn gỗ sồi và ghế đan thủ công" width="900" height="1120">
              <div class="cat__body">
                <span class="cat__count">45 sản phẩm</span>
                <h3>Phòng ăn</h3>
                <span class="cat__link">Xem phòng ăn
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                    stroke-linejoin="round" aria-hidden="true">
                    <path d="M5 12h14M13 6l6 6-6 6" />
                  </svg>
                </span>
              </div>
            </a>
          </div>
        </section>

        <!-- ===== product grid ===== -->
        <section class="section section--ivory" id="shop" aria-labelledby="shop-h">
          <div class="wrap">
            <div class="section-head--between">
              <div>
                <span class="eyebrow">Bộ sưu tập</span>
                <h2 id="shop-h">Những thiết kế dành riêng cho tổ ấm</h2>
              </div>
              <div class="filters" role="tablist" aria-label="Lọc sản phẩm theo danh mục"
                   data-search-active="${not empty searchQuery}"
                   data-home-url="${pageContext.request.contextPath}/home">
                <c:set var="isAllActive" value="${empty activeCategorySlug or activeCategorySlug == 'all'}"/>
                <button class="filter ${isAllActive ? 'is-active' : ''}" type="button" data-filter="all" role="tab"
                        aria-selected="${isAllActive ? 'true' : 'false'}">Tất cả</button>
                <c:forEach var="c" items="${categories}">
                  <c:set var="isCatActive" value="${activeCategorySlug == c.slug}"/>
                  <button class="filter ${isCatActive ? 'is-active' : ''}" type="button" data-filter="${c.slug}" role="tab"
                          aria-selected="${isCatActive ? 'true' : 'false'}">
                    <c:out value="${c.name}" />
                  </button>
                </c:forEach>
              </div>
            </div>

            <div class="products" id="products">
              <c:if test="${empty products}">
                <p style="grid-column: 1 / -1; text-align: center; padding: 2rem 0; color: #70685f;">
                  <c:choose>
                    <c:when test="${not empty searchQuery}">
                      Không tìm thấy sản phẩm nào phù hợp với từ khóa "<strong><c:out value="${searchQuery}"/></strong>".
                    </c:when>
                    <c:otherwise>
                      Chưa có sản phẩm nào.
                    </c:otherwise>
                  </c:choose>
                </p>
              </c:if>

              <c:forEach var="p" items="${products}" varStatus="st">
                <article class="card" data-cat="${p.categorySlug}" data-reveal data-delay="${st.index % 4}">
                  <div class="card__media">
                    <!-- giữ nguyên nút tim <button class="wish"> ... </button> cũ ở đây -->
                    <button class="wish" type="button" aria-label="Lưu <c:out value='${p.name}'/>" aria-pressed="false">
                      <svg viewBox="0 0 24 24" aria-hidden="true">
                        <path
                          d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z" />
                      </svg>
                    </button>
                    <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                      <img src="${pageContext.request.contextPath}/assets/images/${p.image}"
                        alt="<c:out value='${p.name}'/>" width="1000" height="1000">
                    </a>
                  </div>
                  <div class="card__body">
                    <span class="card__ey">
                      <c:out value="${p.categoryName}" />
                    </span>
                    <h3 class="card__name">
                      <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}">
                        <c:out value="${p.name}" />
                      </a>
                    </h3>
                    <p class="card__desc">
                      <c:out value="${p.description}" />
                    </p>
                    <div class="rating"><svg viewBox="0 0 24 24" aria-hidden="true">
                        <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                      </svg> 5 </div>
                    <div class="card__foot">
                      <span class="price">
                        <fmt:formatNumber value="${p.price}" pattern="#,###" /> ₫
                      </span>
                      <button class="add-btn" type="button" data-id="${p.id}" data-name="<c:out value='${p.name}'/>"
                        data-price="${p.price}" data-img="${pageContext.request.contextPath}/assets/images/${p.image}"
                        aria-label="Thêm <c:out value='${p.name}'/> vào giỏ">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                          stroke-linecap="round" aria-hidden="true">
                          <path d="M12 5v14M5 12h14" />
                        </svg>
                      </button>
                    </div>
                  </div>
                </article>
              </c:forEach>
            </div>
          </div>
        </section>

        <!-- ===== lookbook ===== -->
        <section class="section wrap" id="lookbook" aria-labelledby="look-h">
          <div class="section-head--between">
            <div>
              <span class="eyebrow">Cảm hứng bài trí</span>
              <h2 id="look-h">Lookbook không gian Hearth</h2>
            </div>
            <p class="d-none d-md-block" style="max-width:34ch;color:#5c4d3e;margin:0;">Những căn phòng thực tế được đội ngũ thiết kế phối hợp hài hòa.</p>
          </div>
          <div class="look">
            <a class="look__cell look__cell--tall" href="#shop" data-reveal>
              <img src="${pageContext.request.contextPath}/assets/images/look1.jpg"
                alt="Phòng khách ấm áp với ghế bọc vải, bàn gỗ sồi và thảm dệt">
              <span class="look__tag">Xem phòng khách
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </span>
            </a>
            <a class="look__cell look__cell--wide" href="#shop" data-reveal data-delay="1">
              <img src="${pageContext.request.contextPath}/assets/images/look2.jpg"
                alt="Kệ trang trí sảnh đón với đèn gốm và bình hoa">
              <span class="look__tag">Xem góc sảnh
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </span>
            </a>
            <a class="look__cell" href="#shop" data-reveal data-delay="2">
              <img src="${pageContext.request.contextPath}/assets/images/look3.jpg"
                alt="Phòng ngủ tối giản với ga trải giường vải lanh">
              <span class="look__tag">Xem phòng ngủ
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </span>
            </a>
            <a class="look__cell" href="#shop" data-reveal>
              <img src="${pageContext.request.contextPath}/assets/images/showroom.jpg"
                alt="Showroom trưng bày sofa và đèn của Hearth">
              <span class="look__tag">Tham quan showroom
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </span>
            </a>
            <a class="look__cell look__cell--wide" href="#shop" data-reveal data-delay="1">
              <img src="${pageContext.request.contextPath}/assets/images/look4.jpg"
                alt="Góc phòng ăn ấm cúng với bàn gỗ sồi và đèn thả trần">
              <span class="look__tag">Xem phòng ăn
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </span>
            </a>
          </div>
        </section>

        <!-- ===== craft / materials ===== -->
        <section class="section section--oatdeep" id="craft" aria-labelledby="craft-h">
          <div class="wrap craft">
            <div class="craft__media" data-reveal>
              <div class="big"><img src="${pageContext.request.contextPath}/assets/images/craft-wood.jpg"
                  alt="Nghệ nhân gia công gỗ sồi tại xưởng Hearth" width="1200" height="900"></div>
              <div class="small"><img src="${pageContext.request.contextPath}/assets/images/craft-fabric.jpg"
                  alt="Các cuộn vải len và lanh tự nhiên" width="600" height="600"></div>
            </div>
            <div data-reveal data-delay="1">
              <span class="eyebrow">Chất liệu &amp; Chế tác</span>
              <h2 id="craft-h">Ít hơn nhưng tốt hơn — chế tác thủ công</h2>
              <p class="craft__lead">Mỗi sản phẩm Hearth bắt đầu từ những tấm gỗ sồi đạt chuẩn FSC và sợi vải tự nhiên. Chúng tôi gia công, lắp ráp và hoàn thiện trực tiếp tại xưởng để bạn nhận được giá trị thực sự.</p>
              <ul class="mat-list">
                <li>
                  <span class="mat-ico" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                      stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                      <path d="M12 3c2 4 6 6 6 11a6 6 0 0 1-12 0c0-3 1-4 2-6" />
                      <path d="M12 21V11" />
                    </svg></span>
                  <div>
                    <h4>Gỗ sồi nguyên khối chuẩn FSC</h4>
                    <p>Khung gỗ sấy khô ghép mộng truyền thống — nói không với gỗ ép công nghiệp kém bền.</p>
                  </div>
                </li>
                <li>
                  <span class="mat-ico" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                      stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                      <path d="M4 7c4-3 12-3 16 0M4 12c4-3 12-3 16 0M4 17c4-3 12-3 16 0" />
                    </svg></span>
                  <div>
                    <h4>Vải len &amp; lanh tự nhiên</h4>
                    <p>Vải bọc dệt từ sợi thiên nhiên thoáng khí, càng sử dụng lâu càng mềm mại và bền màu.</p>
                  </div>
                </li>
                <li>
                  <span class="mat-ico" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                      stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                      <path
                        d="M12 3v4M12 17v4M3 12h4M17 12h4M6 6l2.5 2.5M15.5 15.5 18 18M18 6l-2.5 2.5M8.5 15.5 6 18" />
                      <circle cx="12" cy="12" r="3" />
                    </svg></span>
                  <div>
                    <h4>Sơn dầu thực vật an toàn</h4>
                    <p>Phủ dầu sáp tự nhiên dễ dàng bảo dưỡng tại nhà, an toàn tuyệt đối cho trẻ nhỏ và thú cưng.</p>
                  </div>
                </li>
              </ul>
              <a href="#shop" class="btn btn--walnut mt-2">Xem sản phẩm xưởng
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </a>
            </div>
          </div>
        </section>

        <!-- ===== sale banner ===== -->
        <section class="section--tight sale" aria-labelledby="sale-h">
          <div class="sale__bg" aria-hidden="true"><img src="${pageContext.request.contextPath}/assets/images/sale.jpg"
              alt="" width="1600" height="900"></div>
          <div class="wrap sale__inner">
            <div data-reveal>
              <span class="eyebrow" style="color:var(--honey-soft)">Ưu đãi giữa mùa</span>
              <h2 id="sale-h">Giảm đến <em>30%</em> cho sofa, đèn &amp; thảm</h2>
              <p>Sự kiện ưu đãi lớn nhất năm sắp kết thúc. Miễn phí giao hàng cho đơn từ 5.000.000 ₫ — không cần nhập mã.</p>
              <a href="#shop" class="btn btn--ember">Mua sắm ngay
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
                  stroke-linejoin="round" aria-hidden="true">
                  <path d="M5 12h14M13 6l6 6-6 6" />
                </svg>
              </a>
            </div>
            <div class="countdown" id="countdown" data-reveal data-delay="1" aria-label="Thời gian ưu đãi còn lại">
              <div class="count-cell"><b id="cd-d">04</b><span>Ngày</span></div>
              <div class="count-cell"><b id="cd-h">12</b><span>Giờ</span></div>
              <div class="count-cell"><b id="cd-m">45</b><span>Phút</span></div>
              <div class="count-cell"><b id="cd-s">30</b><span>Giây</span></div>
            </div>
          </div>
        </section>

        <!-- ===== reviews ===== -->
        <section class="section wrap" id="reviews" aria-labelledby="rev-h">
          <div class="section-head section-head--center">
            <span class="eyebrow eyebrow--center">Khách hàng tin yêu</span>
            <h2 id="rev-h">4.9 / 5 sao từ hơn 3.100 đánh giá</h2>
            <p>Cảm nhận thực tế từ những khách hàng đã gắn bó cùng nội thất Hearth.</p>
          </div>
          <div class="reviews-grid">
            <figure class="review" data-reveal>
              <div class="review__stars" aria-label="Rated 5 out of 5">
                <svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg>
              </div>
              <blockquote class="review__quote">"The Alder sofa arrived flat-boxed and I had it built in twenty minutes.
                Two years and a puppy later it still looks better than the day it came."</blockquote>
              <figcaption class="review__who">
                <img src="${pageContext.request.contextPath}/assets/images/rev-1.jpg" alt="" width="46" height="46">
                <span><b>Priya Raman</b><span>Alder Two-Seat Sofa · Denver</span></span>
                <span class="review__verified"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="m4 12 5 5 11-11" />
                  </svg>Verified</span>
              </figcaption>
            </figure>

            <figure class="review" data-reveal data-delay="1">
              <div class="review__stars" aria-label="Rated 5 out of 5">
                <svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg>
              </div>
              <blockquote class="review__quote">"I agonised over the Loom rug colour, so I ordered swatches first — they
                came in three days, free. The sand tone was exactly right against our oak floor."</blockquote>
              <figcaption class="review__who">
                <img src="${pageContext.request.contextPath}/assets/images/rev-2.jpg" alt="" width="46" height="46">
                <span><b>Marcus Bell</b><span>Loom Wool Rug · Portland</span></span>
                <span class="review__verified"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="m4 12 5 5 11-11" />
                  </svg>Verified</span>
              </figcaption>
            </figure>

            <figure class="review" data-reveal data-delay="2">
              <div class="review__stars" aria-label="Rated 5 out of 5">
                <svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg><svg viewBox="0 0 24 24" aria-hidden="true">
                  <path d="m12 2 3 6.3 6.9.9-5 4.8 1.2 6.8L12 17.8 5.9 20.8 7.1 14l-5-4.8 6.9-.9L12 2Z" />
                </svg>
              </div>
              <blockquote class="review__quote">"The Silva lamp is the piece everyone asks about. Solid brass, properly
                heavy, and the arc reaches right over the couch. Worth every cent — even more so on sale."</blockquote>
              <figcaption class="review__who">
                <img src="${pageContext.request.contextPath}/assets/images/rev-3.jpg" alt="" width="46" height="46">
                <span><b>Elena Fischer</b><span>Silva Arc Floor Lamp · Austin</span></span>
                <span class="review__verified"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                    stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="m4 12 5 5 11-11" />
                  </svg>Verified</span>
              </figcaption>
            </figure>
          </div>
        </section>

        <!-- ===== newsletter ===== -->
        <section class="section--tight wrap" aria-labelledby="news-h">
          <div class="news" data-reveal>
            <div class="news__grid">
              <div>
                <span class="eyebrow" style="color:#fff">Bản tin Hearth</span>
                <h2 id="news-h">Nhận ưu đãi 10% cho đơn hàng đầu tiên</h2>
                <p>Cập nhật sản phẩm mới, gợi ý bài trí không gian và thông tin khuyến mãi sớm nhất.</p>
              </div>
              <div>
                <form class="news__form" id="newsForm" novalidate>
                  <label class="sr-only" for="newsEmail">Địa chỉ email</label>
                  <input type="email" id="newsEmail" name="email" placeholder="email@cuaban.com" autocomplete="email"
                    required>
                  <button class="btn btn--walnut" type="submit">Nhận ưu đãi 10%</button>
                </form>
                <p class="news__msg" id="newsMsg" role="status" aria-live="polite"></p>
                <p class="news__fine">Bằng việc đăng ký, bạn đồng ý với chính sách bảo mật của chúng tôi.</p>
              </div>
            </div>
          </div>
        </section>

        <%@ include file="/WEB-INF/views/common/footer.jsp" %>