<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - ZoneTech</title>
        
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <!-- Custom Login CSS -->
        <link href="css/login.css" rel="stylesheet">
    </head>

    <body>
        <div class="login-container">
            <div class="login-wrapper">
                <div class="row g-0 h-100">
                    <!-- Image Section -->
                    <div class="col-md-6 col-lg-7">
                        <div class="image-section h-100">
                            <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/draw2.svg"
                                 class="login-image" alt="Login illustration">
                        </div>
                    </div>

                    <!-- Form Section -->
                    <div class="col-md-6 col-lg-5">
                        <div class="form-section">
                            <div class="text-center mb-4">
                                <h1 class="login-title">Chào mừng trở lại!</h1>
                                <p class="login-subtitle">Đăng nhập vào tài khoản của bạn</p>
                            </div>

                            <!-- Login Form -->
                            <form action="LoginControl?service=login" method="POST" id="loginForm">
                                <!-- Email Input -->
                                <div class="form-group">
                                    <label class="form-label" for="email">
                                        <i class="fas fa-envelope me-2"></i>Địa chỉ Email
                                    </label>
                                    <input type="email" 
                                           id="email" 
                                           name="email" 
                                           class="form-control" 
                                           placeholder="Nhập email của bạn"
                                           required />
                                    <span class="error-message">
                                        ${mess}
                                    </span>
                                </div>

                                <!-- Password Input -->
                                <div class="form-group">
                                    <label class="form-label" for="password">
                                        <i class="fas fa-lock me-2"></i>Mật khẩu
                                    </label>
                                    <div class="position-relative">
                                        <input type="password" 
                                               id="password" 
                                               name="password" 
                                               class="form-control" 
                                               placeholder="Nhập mật khẩu của bạn"
                                               required />
                                        <button type="button" 
                                                class="btn btn-link position-absolute end-0 top-50 translate-middle-y pe-3"
                                                onclick="togglePassword()"
                                                style="border: none; background: none; color: #666;">
                                            <i class="fas fa-eye" id="toggleIcon"></i>
                                        </button>
                                    </div>
                                </div>

                                <!-- Remember & Forgot -->
                                <div class="remember-forgot">
                                    <div class="form-check">
                                        <input class="form-check-input" 
                                               type="checkbox" 
                                               value="" 
                                               id="remember" 
                                               name="remember" />
                                        <label class="form-check-label" for="remember">
                                            Ghi nhớ đăng nhập
                                        </label>
                                    </div>
                                    <a href="requestPassword" class="forgot-link">
                                        Quên mật khẩu?
                                    </a>
                                </div>

                                <!-- Submit Buttons -->
                                <div class="button-group">
                                    <button type="submit" class="btn-primary" id="loginBtn">
                                        <i class="fas fa-sign-in-alt me-2"></i>
                                        Đăng nhập
                                    </button>
                                    <a class="btn-google"
                                       href="https://accounts.google.com/o/oauth2/auth?client_id=232698013044-v74r2vag33o2c2jtv2636thsakksvns4.apps.googleusercontent.com&redirect_uri=http://localhost:9999/ZoneTech_Web/GoogleLoginHandler&response_type=code&scope=email%20profile%20openid&access_type=offline&prompt=consent">
                                        <i class="fab fa-google"></i>
                                        Google
                                    </a>
                                </div>

                                <!-- Divider -->
                                <div class="divider">
                                    <span class="divider-text">HOẶC</span>
                                </div>

                                <!-- Register Link -->
                                <a href="Register.jsp" class="btn-register">
                                    <i class="fas fa-user-plus me-2"></i>
                                    Tạo tài khoản mới
                                </a>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        
        <script>
            // Toggle password visibility
            function togglePassword() {
                const passwordInput = document.getElementById('password');
                const toggleIcon = document.getElementById('toggleIcon');
                
                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    toggleIcon.classList.remove('fa-eye');
                    toggleIcon.classList.add('fa-eye-slash');
                } else {
                    passwordInput.type = 'password';
                    toggleIcon.classList.remove('fa-eye-slash');
                    toggleIcon.classList.add('fa-eye');
                }
            }

            // Form submission with loading state
            document.getElementById('loginForm').addEventListener('submit', function(e) {
                const loginBtn = document.getElementById('loginBtn');
                const originalText = loginBtn.innerHTML;
                
                // Add loading state
                loginBtn.classList.add('btn-loading');
                loginBtn.innerHTML = '<span style="opacity: 0;">Đăng nhập</span>';
                loginBtn.disabled = true;
                
                // Simulate form processing (remove this in production)
                setTimeout(() => {
                    // This would normally be handled by server response
                    // Remove loading state if there's an error
                    if (document.querySelector('.error-message').textContent.trim()) {
                        loginBtn.classList.remove('btn-loading');
                        loginBtn.innerHTML = originalText;
                        loginBtn.disabled = false;
                    }
                }, 1000);
            });

            // Enhanced form validation
            document.addEventListener('DOMContentLoaded', function() {
                const form = document.getElementById('loginForm');
                const inputs = form.querySelectorAll('input[required]');
                
                inputs.forEach(input => {
                    input.addEventListener('blur', validateField);
                    input.addEventListener('input', clearErrors);
                });
                
                function validateField(e) {
                    const field = e.target;
                    const value = field.value.trim();
                    
                    // Remove existing error styling
                    field.classList.remove('is-invalid');
                    
                    if (!value) {
                        field.classList.add('is-invalid');
                        return false;
                    }
                    
                    // Email validation
                    if (field.type === 'email') {
                        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                        if (!emailRegex.test(value)) {
                            field.classList.add('is-invalid');
                            return false;
                        }
                    }
                    
                    field.classList.add('is-valid');
                    return true;
                }
                
                function clearErrors(e) {
                    const field = e.target;
                    field.classList.remove('is-invalid', 'is-valid');
                }
            });

            // Add entrance animations
            window.addEventListener('load', function() {
                const wrapper = document.querySelector('.login-wrapper');
                wrapper.style.opacity = '0';
                wrapper.style.transform = 'translateY(50px)';
                
                setTimeout(() => {
                    wrapper.style.transition = 'all 0.8s cubic-bezier(0.25, 0.46, 0.45, 0.94)';
                    wrapper.style.opacity = '1';
                    wrapper.style.transform = 'translateY(0)';
                }, 100);
            });
        </script>

        <!-- Additional CSS for validation states -->
        <style>
            .form-control.is-invalid {
                border-color: #e74c3c;
                box-shadow: 0 0 0 4px rgba(231, 76, 60, 0.1);
            }
            
            .form-control.is-valid {
                border-color: #27ae60;
                box-shadow: 0 0 0 4px rgba(39, 174, 96, 0.1);
            }
            
            .form-control.is-invalid:focus {
                border-color: #e74c3c;
                box-shadow: 0 0 0 4px rgba(231, 76, 60, 0.2);
            }
            
            .form-control.is-valid:focus {
                border-color: #27ae60;
                box-shadow: 0 0 0 4px rgba(39, 174, 96, 0.2);
            }
        </style>
    </body>
</html>