<%-- 
    Document   : login.jsp
    Created on : 4 Jun, 2024, 4:48:55 AM
    Author     : HP
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reset Password - ZoneTech</title>
        <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.3/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
        <style>
            body {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                min-height: 100vh;
                display: flex;
                align-items: center;
            }
            .card {
                border: none;
                border-radius: 15px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.1);
                transition: transform 0.3s ease;
            }
            .card:hover {
                transform: translateY(-5px);
            }
            .logo {
                width: 120px;
                margin-bottom: 1.5rem;
            }
            .form-control {
                border-radius: 10px;
                padding: 12px;
                border: 1px solid #e0e0e0;
            }
            .form-control:focus {
                box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
                border-color: #667eea;
            }
            .btn-primary {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                border: none;
                border-radius: 10px;
                padding: 12px;
                font-weight: 600;
                transition: all 0.3s ease;
            }
            .btn-primary:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(102,126,234,0.4);
            }
            .info-text {
                color: #666;
                font-size: 0.9rem;
                margin-top: 1rem;
            }
            .alert {
                border-radius: 10px;
                border: none;
            }
            .back-to-login {
                color: #667eea;
                text-decoration: none;
                font-weight: 500;
                transition: color 0.3s ease;
            }
            .back-to-login:hover {
                color: #764ba2;
            }
            .input-group-text {
                background: transparent;
                border: 1px solid #e0e0e0;
                border-right: none;
            }
            .form-floating > .form-control {
                border-left: none;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-12 col-md-8 col-lg-6 col-xl-5">
                    <div class="card">
                        <div class="card-body p-4 p-md-5">
                            <div class="text-center mb-4">
                                <img src="https://cdn-icons-png.flaticon.com/512/2091/2091947.png" alt="ZoneTech Logo" class="logo">
                                <h3 class="mb-3">Forgot Password?</h3>
                                <p class="text-muted">Enter your email address and we'll send you a link to reset your password.</p>
                            </div>

                            <form action="requestPassword" method="POST">
                                <div class="mb-4">
                                    <div class="input-group">
                                        <span class="input-group-text">
                                            <i class="fas fa-envelope"></i>
                                        </span>
                                        <div class="form-floating flex-grow-1">
                                            <input type="email" class="form-control" name="email" id="email" 
                                                   placeholder="name@example.com" required>
                                            <label for="email">Email address</label>
                                        </div>
                                    </div>
                                </div>

                                <div class="d-grid mb-4">
                                    <button class="btn btn-primary btn-lg" type="submit">
                                        <i class="fas fa-paper-plane me-2"></i>Send Reset Link
                                    </button>
                                </div>

                                <div class="text-center">
                                    <a href="Login.jsp" class="back-to-login">
                                        <i class="fas fa-arrow-left me-1"></i>Back to Login
                                    </a>
                                </div>

                                <c:if test="${not empty mess}">
                                    <div class="alert alert-${mess.contains('success') ? 'success' : 'danger'} mt-4" role="alert">
                                        <i class="fas ${mess.contains('success') ? 'fa-check-circle' : 'fa-exclamation-circle'} me-2"></i>
                                        ${mess}
                                    </div>
                                </c:if>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://unpkg.com/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>