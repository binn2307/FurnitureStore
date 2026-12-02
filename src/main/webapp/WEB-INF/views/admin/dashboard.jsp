<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Quản trị hệ thống · Hearth Furniture</title>

  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,500;9..144,600;9..144,700&family=Figtree:wght@400;500;600;700&display=swap" rel="stylesheet">

  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/vendor/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin.css">
</head>
<body>
  <div class="sidebar-backdrop" id="sidebarBackdrop"></div>

  <div class="admin-layout">
    <!-- ===== Sidebar ===== -->
    <aside class="admin-sidebar" id="adminSidebar">
      <a class="admin-brand" href="${pageContext.request.contextPath}/admin/dashboard">
        <span>Hearth</span>
        <span class="admin-brand__badge">Admin</span>
      </a>

      <nav class="admin-nav" aria-label="Menu quản trị">
        <div class="admin-nav__label">Quản lý cửa hàng</div>
        <button type="button" class="admin-nav__link is-active" data-tab="products-tab">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><path d="M3.27 6.96 12 12.01l8.73-5.05"/><path d="M12 22.08V12"/></svg>
          Sản phẩm
        </button>

        <button type="button" class="admin-nav__link" data-tab="categories-tab">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/></svg>
          Danh mục
        </button>

        <button type="button" class="admin-nav__link" data-tab="orders-tab">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><path d="M3 6h18"/><path d="M16 10a4 4 0 0 1-8 0"/></svg>
          Đơn hàng
        </button>

        <button type="button" class="admin-nav__link" data-tab="users-tab">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
          Tài khoản
        </button>

        <div class="admin-nav__label mt-3">Liên kết nhanh</div>
        <a class="admin-nav__link" href="${pageContext.request.contextPath}/home">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="m3 9 9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
          Xem trang bán hàng
        </a>
      </nav>

      <div class="admin-sidebar__foot">
        <form action="${pageContext.request.contextPath}/logout" method="post">
          <button type="submit" class="admin-nav__link text-danger">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
            Đăng xuất
          </button>
        </form>
      </div>
    </aside>

    <!-- ===== Main Area ===== -->
    <div class="admin-main">
      <header class="admin-topbar">
        <div class="admin-topbar__left">
          <button class="btn btn-outline-secondary btn-sm d-lg-none" type="button" id="sidebarToggle" aria-label="Mở menu">
            ☰
          </button>
          <h1 class="admin-topbar__title" id="topbarTitle">Quản lý sản phẩm</h1>
        </div>

        <div class="admin-user">
          <div class="text-end d-none d-sm-block">
            <div class="fw-semibold" style="font-size: 0.92rem;">
              <c:out value="${empty sessionScope.account.fullName ? sessionScope.account.username : sessionScope.account.fullName}"/>
            </div>
            <div class="text-muted" style="font-size: 0.78rem;">Quản trị viên (ADMIN)</div>
          </div>
          <span class="admin-avatar">
            <c:out value="${fn:toUpperCase(fn:substring(empty sessionScope.account.fullName ? 'A' : sessionScope.account.fullName, 0, 1))}"/>
          </span>
        </div>
      </header>

      <main class="admin-content">
        <!-- Flash Messages -->
        <c:if test="${not empty sessionScope.adminSuccess}">
          <div class="alert alert-success alert-dismissible fade show" role="alert">
            <c:out value="${sessionScope.adminSuccess}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
          </div>
          <c:remove var="adminSuccess" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.adminError}">
          <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <c:out value="${sessionScope.adminError}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
          </div>
          <c:remove var="adminError" scope="session"/>
        </c:if>

        <!-- Stat Cards -->
        <div class="row g-3 mb-4">
          <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
              <div>
                <div class="stat-card__label">Tổng sản phẩm</div>
                <div class="stat-card__value">${fn:length(products)}</div>
              </div>
              <div class="stat-card__icon stat-card__icon--ember">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
              </div>
            </div>
          </div>

          <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
              <div>
                <div class="stat-card__label">Danh mục nội thất</div>
                <div class="stat-card__value">${fn:length(categories)}</div>
              </div>
              <div class="stat-card__icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/></svg>
              </div>
            </div>
          </div>

          <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
              <div>
                <div class="stat-card__label">Đơn hàng</div>
                <div class="stat-card__value">${fn:length(orders)}</div>
              </div>
              <div class="stat-card__icon stat-card__icon--sage">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><path d="M3 6h18"/></svg>
              </div>
            </div>
          </div>

          <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
              <div>
                <div class="stat-card__label">Tài khoản</div>
                <div class="stat-card__value">${fn:length(users)}</div>
              </div>
              <div class="stat-card__icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>
              </div>
            </div>
          </div>
        </div>

        <!-- ===== TAB 1: PRODUCTS ===== -->
        <section class="admin-section is-active" id="products-tab">
          <div class="admin-panel">
            <div class="admin-panel__head">
              <div class="d-flex flex-wrap align-items-center gap-2">
                <h2 class="admin-panel__title me-2">Danh sách sản phẩm</h2>
                <input type="search" id="productSearch" class="form-control form-control-sm" style="width: 220px;" placeholder="Tìm tên sản phẩm...">
                <select id="categoryFilter" class="form-select form-select-sm" style="width: 170px;">
                  <option value="all">Tất cả danh mục</option>
                  <c:forEach var="c" items="${categories}">
                    <option value="${c.id}"><c:out value="${c.name}"/></option>
                  </c:forEach>
                </select>
              </div>

              <button type="button" class="btn btn-ember btn-sm px-3 py-2" id="btnOpenAddProduct" data-bs-toggle="modal" data-bs-target="#productModal">
                + Thêm sản phẩm
              </button>
            </div>

            <div class="table-responsive">
              <table class="table admin-table" id="productsTable">
                <thead>
                  <tr>
                    <th style="width: 60px;">ID</th>
                    <th style="width: 76px;">Ảnh</th>
                    <th>Tên sản phẩm</th>
                    <th>Danh mục</th>
                    <th>Giá bán</th>
                    <th>Mô tả</th>
                    <th class="text-end" style="width: 150px;">Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  <c:if test="${empty products}">
                    <tr>
                      <td colspan="7" class="text-center py-4 text-muted">Chưa có sản phẩm nào trong cơ sở dữ liệu.</td>
                    </tr>
                  </c:if>
                  <c:forEach var="p" items="${products}">
                    <tr data-name="${fn:toLowerCase(p.name)}" data-cat="${p.categoryId}">
                      <td class="fw-semibold text-muted">#${p.id}</td>
                      <td>
                        <img class="product-thumb"
                             src="${pageContext.request.contextPath}/assets/images/${empty p.image ? 'pd-1.jpg' : p.image}"
                             alt="<c:out value='${p.name}'/>">
                      </td>
                      <td>
                        <div class="fw-semibold"><c:out value="${p.name}"/></div>
                        <a href="${pageContext.request.contextPath}/product-detail?id=${p.id}" target="_blank" class="text-muted text-decoration-none" style="font-size: 0.78rem;">
                          Xem trên web ↗
                        </a>
                      </td>
                      <td><span class="cat-badge"><c:out value="${p.categoryName}"/></span></td>
                      <td class="fw-semibold"><fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫</td>
                      <td><div class="desc-truncate" title="<c:out value='${p.description}'/>"><c:out value="${p.description}"/></div></td>
                      <td class="text-end">
                        <button type="button"
                                class="btn btn-outline-secondary btn-sm btn-edit-product"
                                data-bs-toggle="modal"
                                data-bs-target="#productModal"
                                data-id="${p.id}"
                                data-name="<c:out value='${p.name}'/>"
                                data-price="${p.price}"
                                data-cat="${p.categoryId}"
                                data-image="<c:out value='${p.image}'/>"
                                data-desc="<c:out value='${p.description}'/>">
                          Sửa
                        </button>
                        <button type="button"
                                class="btn btn-outline-danger btn-sm btn-delete-product"
                                data-bs-toggle="modal"
                                data-bs-target="#deleteModal"
                                data-id="${p.id}"
                                data-name="<c:out value='${p.name}'/>">
                          Xóa
                        </button>
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </section>

        <!-- ===== TAB 2: CATEGORIES ===== -->
        <section class="admin-section" id="categories-tab">
          <div class="admin-panel">
            <div class="admin-panel__head">
              <h2 class="admin-panel__title">Danh mục sản phẩm</h2>
              <button type="button" class="btn btn-outline-secondary btn-sm" disabled title="Sắp ra mắt">+ Thêm danh mục</button>
            </div>
            <div class="table-responsive">
              <table class="table admin-table">
                <thead>
                  <tr>
                    <th style="width: 80px;">ID</th>
                    <th>Tên danh mục</th>
                    <th>Slug (Đường dẫn lọc)</th>
                  </tr>
                </thead>
                <tbody>
                  <c:forEach var="c" items="${categories}">
                    <tr>
                      <td class="fw-semibold text-muted">#${c.id}</td>
                      <td class="fw-semibold"><c:out value="${c.name}"/></td>
                      <td><code><c:out value="${c.slug}"/></code></td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </section>

        <!-- ===== TAB 3: ORDERS ===== -->
        <section class="admin-section" id="orders-tab">
          <div class="admin-panel">
            <div class="admin-panel__head">
              <div class="d-flex flex-wrap align-items-center gap-2">
                <h2 class="admin-panel__title me-2">Danh sách đơn hàng</h2>
                <input type="search" id="orderSearch" class="form-control form-control-sm" style="width: 220px;" placeholder="Tìm mã đơn, tên khách...">
                <select id="orderStatusFilter" class="form-select form-select-sm" style="width: 170px;">
                  <option value="all">Tất cả trạng thái</option>
                  <option value="Đang xử lý">Đang xử lý</option>
                  <option value="Đang chuẩn bị">Đang chuẩn bị</option>
                  <option value="Đang giao">Đang giao</option>
                  <option value="Hoàn thành">Hoàn thành</option>
                  <option value="Đã hủy">Đã hủy</option>
                </select>
              </div>
              <span class="text-muted small">Tổng: <strong>${fn:length(orders)}</strong> đơn hàng</span>
            </div>

            <div class="table-responsive">
              <table class="table admin-table" id="ordersTable">
                <thead>
                  <tr>
                    <th>Mã đơn</th>
                    <th>Khách hàng</th>
                    <th>Sản phẩm</th>
                    <th>Tổng tiền</th>
                    <th>Thanh toán</th>
                    <th>Trạng thái</th>
                    <th class="text-end" style="width: 140px;">Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  <c:if test="${empty orders}">
                    <tr>
                      <td colspan="7" class="text-center py-4 text-muted">
                        Chưa có đơn hàng nào. Đơn hàng mới từ trang Thanh toán sẽ tự động hiển thị tại đây.
                      </td>
                    </tr>
                  </c:if>
                  <c:forEach var="ord" items="${orders}">
                    <tr data-search="${fn:toLowerCase(ord.orderCode)} ${fn:toLowerCase(ord.receiverName)} ${fn:toLowerCase(ord.phone)}"
                        data-status="${ord.status}">
                      <td>
                        <div class="fw-semibold">#<c:out value="${ord.orderCode}"/></div>
                        <div class="text-muted" style="font-size: 0.78rem;"><c:out value="${ord.createdAt}"/></div>
                      </td>
                      <td>
                        <div class="fw-semibold"><c:out value="${ord.receiverName}"/></div>
                        <div class="text-muted" style="font-size: 0.82rem;"><c:out value="${ord.phone}"/></div>
                      </td>
                      <td>
                        <div class="desc-truncate" title="<c:out value='${ord.itemsSummary}'/>">
                          <c:out value="${ord.itemsSummary}"/>
                        </div>
                      </td>
                      <td class="fw-semibold"><c:out value="${ord.totalDisplay}"/></td>
                      <td style="font-size: 0.86rem;"><c:out value="${ord.paymentMethod}"/></td>
                      <td>
                        <c:choose>
                          <c:when test="${ord.status == 'Hoàn thành'}">
                            <span class="badge bg-success-subtle text-success rounded-pill px-3 py-2">Hoàn thành</span>
                          </c:when>
                          <c:when test="${ord.status == 'Đang giao'}">
                            <span class="badge bg-info-subtle text-info-emphasis rounded-pill px-3 py-2">Đang giao</span>
                          </c:when>
                          <c:when test="${ord.status == 'Đã hủy'}">
                            <span class="badge bg-danger-subtle text-danger rounded-pill px-3 py-2">Đã hủy</span>
                          </c:when>
                          <c:otherwise>
                            <span class="badge rounded-pill px-3 py-2" style="background: #faece8; color: #c2593f;">
                              <c:out value="${ord.status}"/>
                            </span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td class="text-end">
                        <button type="button"
                                class="btn btn-outline-secondary btn-sm btn-manage-order"
                                data-bs-toggle="modal"
                                data-bs-target="#orderModal"
                                data-code="<c:out value='${ord.orderCode}'/>"
                                data-created="<c:out value='${ord.createdAt}'/>"
                                data-name="<c:out value='${ord.receiverName}'/>"
                                data-phone="<c:out value='${ord.phone}'/>"
                                data-address="<c:out value='${ord.address}'/>"
                                data-items="<c:out value='${ord.itemsSummary}'/>"
                                data-total="<c:out value='${ord.totalDisplay}'/>"
                                data-payment="<c:out value='${ord.paymentMethod}'/>"
                                data-status="<c:out value='${ord.status}'/>">
                          Xử lý
                        </button>
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </section>

        <!-- ===== TAB 4: USERS ===== -->
        <section class="admin-section" id="users-tab">
          <div class="admin-panel">
            <div class="admin-panel__head">
              <div class="d-flex flex-wrap align-items-center gap-2">
                <h2 class="admin-panel__title me-2">Danh sách tài khoản</h2>
                <input type="search" id="userSearch" class="form-control form-control-sm" style="width: 220px;" placeholder="Tìm username, họ tên, email...">
                <select id="userRoleFilter" class="form-select form-select-sm" style="width: 150px;">
                  <option value="all">Tất cả vai trò</option>
                  <option value="USER">USER</option>
                  <option value="ADMIN">ADMIN</option>
                </select>
              </div>
              <span class="text-muted small">Tổng: <strong>${fn:length(users)}</strong> tài khoản</span>
            </div>

            <div class="table-responsive">
              <table class="table admin-table" id="usersTable">
                <thead>
                  <tr>
                    <th style="width: 60px;">ID</th>
                    <th>Tên đăng nhập</th>
                    <th>Họ và tên</th>
                    <th>Email</th>
                    <th>Vai trò</th>
                    <th class="text-end" style="width: 210px;">Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  <c:if test="${empty users}">
                    <tr>
                      <td colspan="6" class="text-center py-4 text-muted">Chưa có tài khoản nào.</td>
                    </tr>
                  </c:if>
                  <c:forEach var="u" items="${users}">
                    <tr data-search="${fn:toLowerCase(u.username)} ${fn:toLowerCase(u.fullName)} ${fn:toLowerCase(u.email)}"
                        data-role="${u.role}">
                      <td class="fw-semibold text-muted">#${u.id}</td>
                      <td class="fw-semibold"><c:out value="${u.username}"/></td>
                      <td><c:out value="${u.fullName}"/></td>
                      <td class="text-muted"><c:out value="${u.email}"/></td>
                      <td>
                        <c:choose>
                          <c:when test="${u.role == 'ADMIN'}">
                            <span class="badge rounded-pill px-3 py-1" style="background: #faece8; color: #c2593f;">ADMIN</span>
                          </c:when>
                          <c:otherwise>
                            <span class="cat-badge">USER</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td class="text-end">
                        <c:choose>
                          <c:when test="${sessionScope.account.id == u.id}">
                            <span class="text-muted small fst-italic">Đang đăng nhập</span>
                          </c:when>
                          <c:otherwise>
                            <form action="${pageContext.request.contextPath}/admin/user" method="post" class="d-inline">
                              <input type="hidden" name="action" value="role">
                              <input type="hidden" name="id" value="${u.id}">
                              <input type="hidden" name="role" value="${u.role == 'ADMIN' ? 'USER' : 'ADMIN'}">
                              <button type="submit" class="btn btn-outline-secondary btn-sm">
                                ${u.role == 'ADMIN' ? 'Hạ USER' : 'Cấp ADMIN'}
                              </button>
                            </form>
                            <button type="button"
                                    class="btn btn-outline-danger btn-sm btn-delete-user"
                                    data-bs-toggle="modal"
                                    data-bs-target="#deleteUserModal"
                                    data-id="${u.id}"
                                    data-username="<c:out value='${u.username}'/>">
                              Xóa
                            </button>
                          </c:otherwise>
                        </c:choose>
                      </td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </div>
        </section>
      </main>
    </div>
  </div>

  <!-- ===== Modal Thêm / Sửa Sản phẩm ===== -->
  <div class="modal fade" id="productModal" tabindex="-1" aria-labelledby="productModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <form action="${pageContext.request.contextPath}/admin/product" method="post" enctype="multipart/form-data" id="productForm">
          <input type="hidden" name="action" id="formAction" value="create">
          <input type="hidden" name="id" id="productId" value="">

          <div class="modal-header">
            <h5 class="modal-title" id="productModalLabel">Thêm sản phẩm mới</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
          </div>

          <div class="modal-body">
            <div class="mb-3">
              <label class="form-label fw-medium" for="productName">Tên sản phẩm</label>
              <input type="text" class="form-control" id="productName" name="name" required placeholder="VD: Sofa vải 3 chỗ">
            </div>

            <div class="row g-3 mb-3">
              <div class="col-sm-6">
                <label class="form-label fw-medium" for="productCategory">Danh mục</label>
                <select class="form-select" id="productCategory" name="categoryId" required>
                  <c:forEach var="c" items="${categories}">
                    <option value="${c.id}"><c:out value="${c.name}"/></option>
                  </c:forEach>
                </select>
              </div>
              <div class="col-sm-6">
                <label class="form-label fw-medium" for="productPrice">Giá bán (VNĐ)</label>
                <input type="number" class="form-control" id="productPrice" name="price" min="0" step="1000" required placeholder="12500000">
              </div>
            </div>

            <div class="mb-3">
              <label class="form-label fw-medium" for="productImageFile">Ảnh sản phẩm</label>
              <input type="file" class="form-control" id="productImageFile" name="imageFile" accept="image/*">
              <div class="form-text" id="imageHelpText">Chọn file ảnh (.jpg, .png, .webp) từ máy tính của bạn.</div>
              <div class="mt-2 d-none" id="imagePreviewWrap">
                <img id="imagePreview" src="" alt="Xem trước ảnh" class="product-thumb" style="width: 88px; height: 88px;">
              </div>
            </div>

            <div class="mb-0">
              <label class="form-label fw-medium" for="productDesc">Mô tả sản phẩm</label>
              <textarea class="form-control" id="productDesc" name="description" rows="3" placeholder="Mô tả chất liệu, kích thước, màu sắc..."></textarea>
            </div>
          </div>

          <div class="modal-footer">
            <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Hủy</button>
            <button type="submit" class="btn btn-ember" id="btnSaveProduct">Lưu sản phẩm</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- ===== Modal Xác nhận Xóa Sản phẩm ===== -->
  <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
      <div class="modal-content">
        <form action="${pageContext.request.contextPath}/admin/product" method="post">
          <input type="hidden" name="action" value="delete">
          <input type="hidden" name="id" id="deleteProductId" value="">

          <div class="modal-header">
            <h5 class="modal-title" id="deleteModalLabel">Xác nhận xóa</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
          </div>
          <div class="modal-body">
            Bạn có chắc muốn xóa sản phẩm <strong id="deleteProductName"></strong> không?
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Hủy</button>
            <button type="submit" class="btn btn-danger btn-sm">Xóa ngay</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- ===== Modal Chi tiết & Cập nhật Trạng thái Đơn hàng ===== -->
  <div class="modal fade" id="orderModal" tabindex="-1" aria-labelledby="orderModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <form action="${pageContext.request.contextPath}/admin/order" method="post">
          <input type="hidden" name="action" value="status">
          <input type="hidden" name="orderCode" id="orderModalCodeInput" value="">

          <div class="modal-header">
            <h5 class="modal-title" id="orderModalLabel">Chi tiết đơn hàng</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
          </div>
          <div class="modal-body">
            <div class="p-3 rounded-3 mb-3" style="background: #faf8f4; border: 1px solid #e7e1d6; font-size: 0.92rem;">
              <div class="mb-1"><strong>Khách hàng:</strong> <span id="omName"></span> (<span id="omPhone"></span>)</div>
              <div class="mb-1"><strong>Địa chỉ:</strong> <span id="omAddress"></span></div>
              <div class="mb-1"><strong>Sản phẩm:</strong> <span id="omItems"></span></div>
              <div class="mb-1"><strong>Thanh toán:</strong> <span id="omPayment"></span></div>
              <div><strong>Tổng tiền:</strong> <strong id="omTotal" style="color: var(--ember);"></strong></div>
            </div>

            <div>
              <label class="form-label fw-medium" for="orderModalStatus">Cập nhật trạng thái đơn hàng</label>
              <select class="form-select" id="orderModalStatus" name="status">
                <option value="Đang xử lý">Đang xử lý</option>
                <option value="Đang chuẩn bị">Đang chuẩn bị</option>
                <option value="Đang giao">Đang giao</option>
                <option value="Hoàn thành">Hoàn thành</option>
                <option value="Đã hủy">Đã hủy</option>
              </select>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Đóng</button>
            <button type="submit" class="btn btn-ember">Lưu trạng thái</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- ===== Modal Xác nhận Xóa Tài khoản ===== -->
  <div class="modal fade" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm">
      <div class="modal-content">
        <form action="${pageContext.request.contextPath}/admin/user" method="post">
          <input type="hidden" name="action" value="delete">
          <input type="hidden" name="id" id="deleteUserId" value="">

          <div class="modal-header">
            <h5 class="modal-title" id="deleteUserModalLabel">Xóa tài khoản</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
          </div>
          <div class="modal-body">
            Bạn có chắc muốn xóa tài khoản <strong id="deleteUserName"></strong> không?
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal">Hủy</button>
            <button type="submit" class="btn btn-danger btn-sm">Xóa ngay</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <script src="${pageContext.request.contextPath}/assets/js/vendor/bootstrap.bundle.min.js"></script>
  <script>
    (function () {
      // 1. Mobile sidebar toggle
      var sidebar = document.getElementById('adminSidebar');
      var backdrop = document.getElementById('sidebarBackdrop');
      var toggleBtn = document.getElementById('sidebarToggle');

      function closeSidebar() {
        sidebar.classList.remove('is-open');
        backdrop.classList.remove('is-open');
      }

      if (toggleBtn) {
        toggleBtn.addEventListener('click', function () {
          sidebar.classList.toggle('is-open');
          backdrop.classList.toggle('is-open');
        });
      }
      if (backdrop) {
        backdrop.addEventListener('click', closeSidebar);
      }

      // 2. Sidebar tab switching
      var tabTitles = {
        'products-tab': 'Quản lý sản phẩm',
        'categories-tab': 'Quản lý danh mục',
        'orders-tab': 'Quản lý đơn hàng',
        'users-tab': 'Quản lý tài khoản'
      };
      var topbarTitle = document.getElementById('topbarTitle');
      document.querySelectorAll('.admin-nav__link[data-tab]').forEach(function (btn) {
        btn.addEventListener('click', function () {
          var targetId = btn.getAttribute('data-tab');
          document.querySelectorAll('.admin-nav__link[data-tab]').forEach(function (b) {
            b.classList.remove('is-active');
          });
          document.querySelectorAll('.admin-section').forEach(function (sec) {
            sec.classList.remove('is-active');
          });
          btn.classList.add('is-active');
          var targetEl = document.getElementById(targetId);
          if (targetEl) targetEl.classList.add('is-active');
          if (topbarTitle && tabTitles[targetId]) {
            topbarTitle.textContent = tabTitles[targetId];
          }
          closeSidebar();
        });
      });

      // 3. Live search & filter products
      var searchInput = document.getElementById('productSearch');
      var catFilter = document.getElementById('categoryFilter');
      var rows = document.querySelectorAll('#productsTable tbody tr[data-name]');

      function filterProducts() {
        var q = (searchInput.value || '').trim().toLowerCase();
        var cat = catFilter.value;
        rows.forEach(function (row) {
          var name = row.getAttribute('data-name') || '';
          var rowCat = row.getAttribute('data-cat') || '';
          var matchText = !q || name.indexOf(q) !== -1;
          var matchCat = cat === 'all' || rowCat === cat;
          row.style.display = (matchText && matchCat) ? '' : 'none';
        });
      }
      if (searchInput) searchInput.addEventListener('input', filterProducts);
      if (catFilter) catFilter.addEventListener('change', filterProducts);

      // 4. Add / Edit Product Modal & Image Preview
      var contextPath = '${pageContext.request.contextPath}';
      var modalTitle = document.getElementById('productModalLabel');
      var formAction = document.getElementById('formAction');
      var productId = document.getElementById('productId');
      var productName = document.getElementById('productName');
      var productPrice = document.getElementById('productPrice');
      var productCat = document.getElementById('productCategory');
      var productImageFile = document.getElementById('productImageFile');
      var imageHelpText = document.getElementById('imageHelpText');
      var imagePreviewWrap = document.getElementById('imagePreviewWrap');
      var imagePreview = document.getElementById('imagePreview');
      var productDesc = document.getElementById('productDesc');

      function showPreview(src) {
        if (src) {
          imagePreview.src = src;
          imagePreviewWrap.classList.remove('d-none');
        } else {
          imagePreview.src = '';
          imagePreviewWrap.classList.add('d-none');
        }
      }

      if (productImageFile) {
        productImageFile.addEventListener('change', function () {
          var file = productImageFile.files && productImageFile.files[0];
          if (file) {
            showPreview(URL.createObjectURL(file));
          }
        });
      }

      document.getElementById('btnOpenAddProduct').addEventListener('click', function () {
        modalTitle.textContent = 'Thêm sản phẩm mới';
        formAction.value = 'create';
        productId.value = '';
        productName.value = '';
        productPrice.value = '';
        if (productCat.options.length > 0) productCat.selectedIndex = 0;
        productImageFile.value = '';
        imageHelpText.textContent = 'Chọn file ảnh (.jpg, .png, .webp) từ máy tính của bạn.';
        showPreview('');
        productDesc.value = '';
      });

      document.querySelectorAll('.btn-edit-product').forEach(function (btn) {
        btn.addEventListener('click', function () {
          modalTitle.textContent = 'Chỉnh sửa sản phẩm #' + btn.dataset.id;
          formAction.value = 'update';
          productId.value = btn.dataset.id;
          productName.value = btn.dataset.name || '';
          productPrice.value = btn.dataset.price || '';
          productCat.value = btn.dataset.cat || '';
          productImageFile.value = '';
          imageHelpText.textContent = 'Để trống nếu muốn giữ nguyên ảnh hiện tại.';
          var existingImg = btn.dataset.image ? (contextPath + '/assets/images/' + btn.dataset.image) : '';
          showPreview(existingImg);
          productDesc.value = btn.dataset.desc || '';
        });
      });

      // 5. Delete Product Modal
      document.querySelectorAll('.btn-delete-product').forEach(function (btn) {
        btn.addEventListener('click', function () {
          document.getElementById('deleteProductId').value = btn.dataset.id;
          document.getElementById('deleteProductName').textContent = btn.dataset.name;
        });
      });

      // 6. Live search & filter Orders
      var orderSearch = document.getElementById('orderSearch');
      var orderStatusFilter = document.getElementById('orderStatusFilter');
      var orderRows = document.querySelectorAll('#ordersTable tbody tr[data-search]');

      function filterOrders() {
        var q = (orderSearch.value || '').trim().toLowerCase();
        var st = orderStatusFilter.value;
        orderRows.forEach(function (row) {
          var txt = row.getAttribute('data-search') || '';
          var rowSt = row.getAttribute('data-status') || '';
          row.style.display = ((!q || txt.indexOf(q) !== -1) && (st === 'all' || rowSt === st)) ? '' : 'none';
        });
      }
      if (orderSearch) orderSearch.addEventListener('input', filterOrders);
      if (orderStatusFilter) orderStatusFilter.addEventListener('change', filterOrders);

      // 7. Order Modal
      document.querySelectorAll('.btn-manage-order').forEach(function (btn) {
        btn.addEventListener('click', function () {
          document.getElementById('orderModalLabel').textContent = 'Đơn hàng #' + btn.dataset.code + ' (' + btn.dataset.created + ')';
          document.getElementById('orderModalCodeInput').value = btn.dataset.code;
          document.getElementById('omName').textContent = btn.dataset.name;
          document.getElementById('omPhone').textContent = btn.dataset.phone;
          document.getElementById('omAddress').textContent = btn.dataset.address;
          document.getElementById('omItems').textContent = btn.dataset.items;
          document.getElementById('omPayment').textContent = btn.dataset.payment;
          document.getElementById('omTotal').textContent = btn.dataset.total;
          document.getElementById('orderModalStatus').value = btn.dataset.status || 'Đang xử lý';
        });
      });

      // 8. Live search & filter Users
      var userSearch = document.getElementById('userSearch');
      var userRoleFilter = document.getElementById('userRoleFilter');
      var userRows = document.querySelectorAll('#usersTable tbody tr[data-search]');

      function filterUsers() {
        var q = (userSearch.value || '').trim().toLowerCase();
        var role = userRoleFilter.value;
        userRows.forEach(function (row) {
          var txt = row.getAttribute('data-search') || '';
          var rowRole = row.getAttribute('data-role') || '';
          row.style.display = ((!q || txt.indexOf(q) !== -1) && (role === 'all' || rowRole === role)) ? '' : 'none';
        });
      }
      if (userSearch) userSearch.addEventListener('input', filterUsers);
      if (userRoleFilter) userRoleFilter.addEventListener('change', filterUsers);

      // 9. Delete User Modal
      document.querySelectorAll('.btn-delete-user').forEach(function (btn) {
        btn.addEventListener('click', function () {
          document.getElementById('deleteUserId').value = btn.dataset.id;
          document.getElementById('deleteUserName').textContent = btn.dataset.username;
        });
      });

      // 10. Activate tab from URL (?tab=users-tab or ?tab=orders-tab)
      var urlTab = new URLSearchParams(window.location.search).get('tab');
      if (urlTab) {
        var targetBtn = document.querySelector('.admin-nav__link[data-tab="' + urlTab + '"]');
        if (targetBtn) targetBtn.click();
      }
    })();
  </script>
</body>
</html>
