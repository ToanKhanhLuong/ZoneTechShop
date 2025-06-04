<%-- 
    Document   : ViewFeedback
    Created on : Jun 2, 2025, 10:23:25 PM
    Author     : admin
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <!-- Google font -->
        <link href="https://fonts.googleapis.com/css?family=Montserrat:400,500,700" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

        <!-- Bootstrap -->
        <link rel="stylesheet" href="css/bootstrap.min.css"/>

        <!-- Slick & Other CSS -->
        <link rel="stylesheet" href="css/slick.css"/>
        <link rel="stylesheet" href="css/slick-theme.css"/>
        <link rel="stylesheet" href="css/nouislider.min.css"/>
        <link rel="stylesheet" href="css/font-awesome.min.css"/>
        <link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <!-- HEADER -->
        <div id="top-header">
            <div class="container">
                <ul class="header-links pull-left">
                    <li><a href="#"><i class="fa fa-phone"></i> 0337152569</a></li>
                    <li><a href="#"><i class="fa fa-envelope-o"></i> zonetech@.com</a></li>
                    <li><a href="#"><i class="fa fa-map-marker"></i> FPT</a></li>
                </ul>
                <ul class="header-links pull-right">
                    <c:if test="${sessionScope.acc != null}">
                        <li><a href="Profile.jsp">Hello ${sessionScope.acc.name}</a></li>
                        <li><a href="LogoutControl">Logout</a></li>
                        </c:if>
                        <c:if test="${sessionScope.acc == null}">
                        <li><a href="Login.jsp">Login</a></li>
                        </c:if>
                </ul>
            </div>
        </div>
        <!-- /HEADER -->
        <!-- Back link -->
        <div class="d-flex flex-row align-items-center text-danger" style="margin-left: 50px; margin-top: 30px">
            <i class="fa fa-long-arrow-left mr-2" for="back"></i>
            <h6 class="mb-0"><a href="HomePage.jsp" class="text-danger" id="back">Back to Home</a></h6>
        </div>
        <!--        View Feedback:-->
        <div class="container mt-4">
            <h2 class="text-center mb-4">Danh sách Góp ý</h2>
            <h2></h2>
            <table class="table table-striped table-bordered">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Thiết kế</th>
                        <th>Tổng thể</th>
                        <th>Bình luận</th>
                        <th>Thông tin liên hệ</th>
                        <th>Mục đích truy cập</th>
                        <th>Hoàn thành mục tiêu</th>
                        <th>Tần suất truy cập</th>
                        <th>Thời gian gửi</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="feedback" items="${requestScope.feedbackList}">
                        <tr>
                            <td>${feedback.id}</td>
                            <td>${feedback.designRating}</td>
                            <td>${feedback.overallRating}</td>
                            <td>${feedback.comment}</td>
                            <td>${feedback.contactInfo}</td>
                            <td>${feedback.visitPurpose}</td>
                            <td>${feedback.goalAchieved}</td>
                            <td>${feedback.visitFrequency}</td>
                            <td>${feedback.submittedAt}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty requestScope.feedbackList}">
                        <tr>
                            <td colspan="9" class="text-center">Chưa có góp ý nào.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
        <!-- /FOOTER -->
    </body>
</html>
