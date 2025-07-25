<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="section" style="padding: 24px 0;">
    <div class="container">
        <div class="row">
            <!-- Sidebar category -->
            <div class="col-md-3">
                <div class="category-nav"
                     style="background: #fff; border-radius: 8px; box-shadow: 0 2px 8px #eee; padding: 16px 0;">
                    <h4 style="padding-left: 24px; font-weight: 600;">Danh mục sản phẩm</h4>

                    <ul style="list-style: none; padding: 0; margin: 0;">
                        <c:forEach items="${categoryList}" var="category">
                            <li>
                                <a href="pc-gaming-stream?id=${category.category_id}"
                                   style="color: #333; text-decoration: none; display: flex; align-items: center; padding: 10px 24px;">
                                    <i class="fa
                                       <c:choose>
                                           <c:when test=" ${category.name eq 'PC Gaming' }">fa-gamepad</c:when>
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
                                       " style="margin-right: 10px;">
                                    </i>
                                    ${category.name}
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
            </div>
            <!-- Main banner + shop boxes -->
            <div class="col-md-9">
                <c:if test="${not empty banner1}">
                    <a href="banner-detail?banner_id=${banner1.banner_id}">
                        <img src="${pageContext.request.contextPath}/${banner1.image_url}" alt="${banner1.name}"
                             style="width:100%; border-radius:10px; margin-bottom: 24px;">
                    </a>
                </c:if>
                <div class="row">
                    <div class="col-md-4 col-xs-6">
                        <c:if test="${not empty banner2}">
                            <div class="shop">
                                <div class="shop-img" style="aspect-ratio: 4 / 3; overflow: hidden;">
                                    <a href="banner-detail?banner_id=${banner2.banner_id}">
                                        <img src="${pageContext.request.contextPath}/${banner2.image_url}" alt="${banner2.name}"
                                             style="width:100%; height: 100%; object-fit: cover;">
                                    </a>
                                </div>
                                <div class="shop-body">
                                    <h3>${banner2.name}</h3>
                                    <!--                      <a href="${banner2.target_url}" class="cta-btn">Mua ngay <i
                                        class="fa fa-arrow-circle-right"></i></a>-->
                                    <a href="banner-detail?banner_id=${banner2.banner_id}" class="cta-btn">Xem chi tiết banner <i
                                            class="fa fa-arrow-circle-right"></i></a>
                                </div>
                            </div>
                        </c:if>
                    </div>
                    <div class="col-md-4 col-xs-6">
                        <c:if test="${not empty banner3}">
                            <div class="shop">
                                <div class="shop-img" style="aspect-ratio: 4 / 3; overflow: hidden;">
                                    <a href="banner-detail?banner_id=${banner3.banner_id}">
                                        <img src="${pageContext.request.contextPath}/${banner3.image_url}" alt="${banner3.name}"
                                             style="width:100%; height: 100%; object-fit: cover;">
                                    </a>
                                </div>
                                <div class="shop-body">
                                    <h3>${banner3.name}</h3>
                                    <!--                      <a href="${banner3.target_url}" class="cta-btn">Mua ngay <i
                                        class="fa fa-arrow-circle-right"></i></a>-->
                                    <a href="banner-detail?banner_id=${banner3.banner_id}" class="cta-btn">Xem chi tiết banner <i
                                            class="fa fa-arrow-circle-right"></i></a>
                                </div>
                            </div>
                        </c:if>
                    </div>
                    <div class="col-md-4 col-xs-6">
                        <c:if test="${not empty banner4}">
                            <div class="shop">
                                <div class="shop-img" style="aspect-ratio: 4 / 3; overflow: hidden;">
                                    <a href="banner-detail?banner_id=${banner4.banner_id}">
                                        <img src="${pageContext.request.contextPath}/${banner4.image_url}" alt="${banner4.name}"
                                             style="width:100%; height: 100%; object-fit: cover;">
                                    </a>
                                </div>
                                <div class="shop-body">
                                    <h3>${banner4.name}</h3>
                                    <!--                      <a href="${banner4.target_url}" class="cta-btn">Mua ngay <i
                                        class="fa fa-arrow-circle-right"></i></a>-->
                                    <a href="banner-detail?banner_id=${banner4.banner_id}" class="cta-btn">Xem chi tiết banner <i
                                            class="fa fa-arrow-circle-right"></i></a>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>