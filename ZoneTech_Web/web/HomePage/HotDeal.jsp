<%-- Document : HotDeal Created on : May 29, 2025, 4:51:06 PM Author : admin --%>

<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>

    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>

    <body>
        <!-- HOT DEAL SECTION -->
        <div id="hot-deal" class="section">
            <!-- container -->
            <div class="container">
                <!-- row -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="hot-deal" style="text-align:center;">
                            <c:if test="${not empty banner1}">
                                <ul class="hot-deal-countdown" id="hot-deal-countdown">
                                    <li>
                                        <div>
                                            <h3 id="days">00</h3>
                                            <span>Ngày</span>
                                        </div>
                                    </li>
                                    <li>
                                        <div>
                                            <h3 id="hours">00</h3>
                                            <span>Giờ</span>
                                        </div>
                                    </li>
                                    <li>
                                        <div>
                                            <h3 id="minutes">00</h3>
                                            <span>Phút</span>
                                        </div>
                                    </li>
                                    <li>
                                        <div>
                                            <h3 id="seconds">00</h3>
                                            <span>Giây</span>
                                        </div>
                                    </li>
                                </ul>

                                <h1>Hot Deal</h1>
                                <h2 class="text-uppercase">${banner1.name}</h2>
                                <p>${banner1.description}</p>
                                <a class="primary-btn cta-btn"
                                   href="banner-detail?banner_id=${banner1.banner_id}">Xem ngay</a>
                                <script>
                                    // Lấy thời gian kết thúc từ server (banner1.end_date)
                                    var endDate = '<fmt:formatDate value="${banner1.end_date}" pattern="yyyy-MM-dd\'T\'HH:mm:ss"/>';
                                    var countDownDate = new Date(endDate.replace('T', ' ').replace(/-/g, '/')).getTime();
                                    var x = setInterval(function () {
                                        var now = new Date().getTime();
                                        var distance = countDownDate - now;
                                        var days = Math.floor(distance / (1000 * 60 * 60 * 24));
                                        var hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
                                        var minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
                                        var seconds = Math.floor((distance % (1000 * 60)) / 1000);
                                        document.getElementById("days").innerHTML = days < 10 ? '0' + days : days;
                                        document.getElementById("hours").innerHTML = hours < 10 ? '0' + hours : hours;
                                        document.getElementById("minutes").innerHTML = minutes < 10 ? '0' + minutes : minutes;
                                        document.getElementById("seconds").innerHTML = seconds < 10 ? '0' + seconds : seconds;
                                        if (distance < 0) {
                                            clearInterval(x);
                                            document.getElementById("hot-deal-countdown").innerHTML = '<li><div><h3>00</h3><span>Đã kết thúc</span></div></li>';
                                        }
                                    }, 1000);
                                </script>
                            </c:if>
                            <c:if test="${empty banner1}">
                                <h2>Không có Hot Deal nào!</h2>
                            </c:if>
                        </div>
                    </div>
                </div>
                <!-- /row -->
            </div>
            <!-- /container -->
        </div>
        <!-- /HOT DEAL SECTION -->
    </body>

</html>
