<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Section</title>
  <!-- Bootstrap CSS (optional, for grid/layout) -->
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.1/dist/css/bootstrap.min.css"
    rel="stylesheet"
  />
  <!-- Font Awesome for icons -->
  <link
    rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
    integrity="sha512-…"
    crossorigin="anonymous"
    referrerpolicy="no-referrer"
  />

  <style>
  /* ================= SIDEBAR NAVIGATION ================= */
  .category-nav {
    width: 260px;
    background: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    font-family: 'Segoe UI', sans-serif;
  }
  .category-nav ul {
    list-style: none;
    margin: 0;
    padding: 0;
  }
  .category-nav li {
    position: relative;
  }
  .category-nav a {
    display: flex;
    align-items: center;
    padding: 10px 16px;
    color: #333;
    text-decoration: none;
    font-size: 0.95rem;
    transition: background .2s, color .2s;
    cursor: pointer;
  }
  .category-nav a:hover {
    background: #f5f5f5;
    color: #000;
  }
  .category-nav a i {
    width: 20px;
    margin-right: 10px;
    text-align: center;
    font-size: 1rem;
    color: #555;
  }

  /* submenu hidden by default */
  .category-nav .submenu {
    display: none;
    position: absolute;
    top: 0;
    left: 100%;
    width: 260px;
    background: #fff;
    border-radius: 0 8px 8px 0;
    box-shadow: 2px 0 8px rgba(0,0,0,0.1);
    z-index: 100;
  }
  /* show submenu on hover */
  .category-nav li:hover > .submenu {
    display: block;
  }
  /* deeper submenu */
  .category-nav .submenu .submenu {
    left: 100%;
    top: 0;
  }
  </style>
</head>
<body>
  <div class="section" style="padding: 24px 0;">
    <div class="container">
      <div class="row">
        <!-- Sidebar category -->
        <div class="col-md-3">
          <div class="category-nav" style="background: #fff; border-radius: 8px; box-shadow: 0 2px 8px #eee; padding: 16px 0;">
            <h4 style="padding-left: 24px; font-weight: 600;">Danh mục sản phẩm</h4>
            
            <ul style="list-style: none; padding: 0; margin: 0;">
              <c:forEach items="${categoryList}" var="category">
                <li>
                  <a href="pc-gaming-stream?id=${category.category_id}" style="color: #333; text-decoration: none; display: flex; align-items: center; padding: 10px 24px;">
                    <i class="fa
                      <c:choose>
                        <c:when test="${category.name eq 'PC Gaming'}">fa-gamepad</c:when>
                        <c:when test="${category.name eq 'PC Văn Phòng'}">fa-desktop</c:when>
                        <c:when test="${category.name eq 'PC Workstation'}">fa-server</c:when>
                        <c:when test="${category.name eq 'PC Đồ hoạ, thiết kế'}">fa-paint-brush</c:when>
                        <c:when test="${category.name eq 'Laptop'}">fa-laptop</c:when>
                        <c:when test="${category.name eq 'Linh kiện máy tính'}">fa-microchip</c:when>
                        <c:when test="${category.name eq 'Gaming Gear'}">fa-keyboard-o</c:when>
                        <c:when test="${category.name eq 'Game Console'}">fa-gamepad</c:when>
                        <c:when test="${category.name eq 'Thiết bị mạng'}">fa-sitemap</c:when>
                        <c:when test="${category.name eq 'Loa, tai nghe, mic, webcam'}">fa-headphones</c:when>
                        <c:when test="${category.name eq 'Thiết bị văn phòng'}">fa-print</c:when>
                        <c:otherwise>fa-folder</c:otherwise>
                      </c:choose>
                    " style="margin-right: 10px;"></i>
                    ${category.name}
                  </a>
                </li>
              </c:forEach>
            </ul>
          </div>
        </div>
        <!-- Main banner + shop boxes -->
        <div class="col-md-9">
          <img src="https://intphcm.com/data/upload/banner-la-gi.jpg" alt="Banner" style="width:100%; border-radius:10px; margin-bottom: 24px;">
          <div class="row">
            <div class="col-md-4 col-xs-6">
              <div class="shop">
                <div class="shop-img">
                  <img src="https://hanoicomputercdn.com/media/lib/06-01-2025/may-choi-game-sony-playstation-5-ps5-slim-console-30th-anniversary-limited-edition8.jpg" alt="">
                </div>
                <div class="shop-body">
                  <h3>Máy chơi game<br>PS5</h3>
                  <a href="#" class="cta-btn">Mua ngay <i class="fa fa-arrow-circle-right"></i></a>
                </div>
              </div>
            </div>
            <div class="col-md-4 col-xs-6">
              <div class="shop">
                <div class="shop-img">
                  <img src="https://bizweb.dktcdn.net/100/329/122/files/switch-2-nang-tam-trai-nghiem-voi-loat-game-bom-tan.webp?v=1723792860446" alt="">
                </div>
                <div class="shop-body">
                  <h3>Nintendo Switch<br>2</h3>
                  <a href="#" class="cta-btn">Mua ngay <i class="fa fa-arrow-circle-right"></i></a>
                </div>
              </div>
            </div>
            <div class="col-md-4 col-xs-6">
              <div class="shop">
                <div class="shop-img">
                  <img src="https://cdn.tgdd.vn/Files/2022/08/13/1456027/ramandromforpc_1280x720-800-resize.jpg" alt="">
                </div>
                <div class="shop-body">
                  <h3>RTX5090<br>i9 14900k</h3>
                  <a href="#" class="cta-btn">Mua ngay <i class="fa fa-arrow-circle-right"></i></a>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS bundle (with Popper) -->
  <script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.4.1/dist/js/bootstrap.bundle.min.js"
  ></script>
</body>
</html>
