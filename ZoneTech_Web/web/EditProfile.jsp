
<%-- 
    Document   : Profile.jsp
    Created on : May 30, 2025
    Author     : admin
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>ZoneTech</title>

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

        <style>
            #card {
                margin: 60px auto;
                max-width: 960px;
                border-radius: 12px;
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
                background-color: #fff;
            }

            .profile-left {
                padding: 40px 20px;
                border-right: 2px solid #e0e0e0;
                text-align: center;
                height: 100%;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
            }

            .profile-left img {
                width: 100%;
                max-width: 250px;
                height: 250px;
                object-fit: cover;
                border: 4px solid #e50914;
                background-color: #f8f8f8;
            }

            .profile-right {
                padding: 30px;
            }

            .form-label {
                font-weight: 500;
                margin-top: 15px;
            }

            .btn-save {
                margin-top: 30px;
                float: right;
                padding: 10px 25px;
                font-weight: 500;
            }

            @media (max-width: 768px) {
                .profile-left {
                    border-right: none;
                    border-bottom: 2px solid #e0e0e0;
                }

                .btn-save {
                    float: none;
                    width: 100%;
                }
            }
        </style>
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
            <h6 class="mb-0"><a href="shipper-console" class="text-danger" id="back">Back to Shipper Console</a></h6>
        </div>

        <!-- Profile Card -->
        <div class="container rounded bg-white shadow" id="card">
            <form action="editProfile?service=editProfile" method="POST" enctype="multipart/form-data">
                <div class="row no-gutters d-flex" style="min-height: 400px;">
                    <!-- Avatar -->
                    <div class="col-md-4 profile-left">
                        <img src="${sessionScope.acc.avatar != null ? sessionScope.acc.avatar : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKI5TAOsqD7FtzJjsuO-eH0OxinunQMrWjug&s'}" alt="User Avatar" id="avatar-preview">
                        <div class="mt-3">
                            <label for="avatar" class="btn btn-outline-danger">
                                <i class="fa fa-camera"></i> Change Avatar
                            </label>
                            <input type="file" id="avatar" name="avatar" accept="image/*" style="display: none;" onchange="previewImage(this)">
                        </div>
                        <h5 class="mt-3">${sessionScope.acc.name}</h5>
                    </div>

                    <!-- Form -->
                    <div class="col-md-8 profile-right">
                        <div class="row">
                            <div class="col-md-12">
                                <!-- Error message display -->
                                <c:if test="${not empty mess}">
                                    <div class="alert alert-danger" role="alert">
                                        ${mess}
                                    </div>
                                </c:if>

                                <label class="form-label">Name:</label>
                                <input type="text" name="name" class="form-control" value="${sessionScope.acc.name}" />

                                <label class="form-label">Email:</label>
                                <input type="email" class="form-control" value="${sessionScope.acc.email}" readonly />

                                <!-- Password change section -->
                                <c:if test="${not sessionScope.isGoogleAccount}">
                                    <div class="password-change-section mt-4">
                                        
                                        <div class="form-group">
                                            <label class="form-label">Old Password:</label>
                                            <input type="password" name="oldPassword" class="form-control" />
                                        </div>

                                        <div class="form-group">
                                            <label class="form-label">New Password:</label>
                                            <input type="password" name="newPassword" class="form-control" />
                                        </div>

                                        <div class="form-group">
                                            <label class="form-label">Confirm Password:</label>
                                            <input type="password" name="confirmPassword" class="form-control" />
                                        </div>
                                    </div>
                                </c:if>

                                <label class="form-label">Phone:</label>
                                <input type="text" name="phone" class="form-control" value="${sessionScope.acc.phone}" />

                                <label class="form-label">Address:</label>
                                <input type="text" name="address" class="form-control" value="${sessionScope.acc.address}" />

                                <label class="form-label">Ward:</label>
                                <input type="text" name="ward" class="form-control" value="${sessionScope.acc.ward}" />

                                <label class="form-label">District:</label>
                                <input type="text" name="district" class="form-control" value="${sessionScope.acc.district}" />

                                <label class="form-label">Province:</label>
                                <input type="text" name="province" class="form-control" value="${sessionScope.acc.province}" />
                            </div>
                        </div>

                        <!-- Nếu là Google Account thì thêm ghi chú -->
                        <c:if test="${sessionScope.isGoogleAccount}">
                            <p class="text-muted mt-3" style="font-style: italic; color: #888;">
                                *You are logged in with Google. Password change is not available.
                            </p>
                        </c:if>

                        <button type="submit" class="btn btn-danger btn-save">Update Profile</button>
                    </div>

                </div>
            </form>
        </div>

        <!-- Add JavaScript for image preview -->
        <script>
            function previewImage(input) {
                if (input.files && input.files[0]) {
                    var reader = new FileReader();
                    reader.onload = function (e) {
                        document.getElementById('avatar-preview').src = e.target.result;
                    }
                    reader.readAsDataURL(input.files[0]);
                }
            }
        </script>

        <!-- FOOTER -->
        <jsp:include page="HomePage/Footer.jsp"/>
    </body>
</html>
