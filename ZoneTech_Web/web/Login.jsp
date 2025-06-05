<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <!-- Bootstrap CSS -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- MDB CSS -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/7.1.0/mdb.min.css" rel="stylesheet">
        <!-- Font Awesome -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
        <style>
            .divider:after,
            .divider:before {
                content: "";
                flex: 1;
                height: 1px;
                background: #eee;
            }
        </style>
    </head>

    <body>
        <section class="vh-100">
            <div class="container py-5 h-100">
                <div class="row d-flex align-items-center justify-content-center h-100">
                    <div class="col-md-8 col-lg-7 col-xl-6">
                        <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/draw2.svg"
                             class="img-fluid" alt="Phone image">
                    </div>

                    <!--                    Error message-->
                    <div class="col-md-7 col-lg-5 col-xl-5 offset-xl-1">


                        <!--                        Login with user_id + password-->
                        <form action="LoginControl?service=login" method="POST">
                            <!-- Email input -->
                            <div class="form-outline mb-4">
                                <label class="form-label" for="email">Email address:</label>
                                <input type="email" id="email" name="email" class="form-control form-control-lg" required />
                                <a style="color: red">
                                    ${mess}
                                </a>
                            </div>

                            <!-- Password input -->
                            <div class="form-outline mb-4">
                                <label class="form-label" for="password">Password</label>
                                <input type="password" id="password" name="password" class="form-control form-control-lg" required />
                            </div>

                            <div class="d-flex justify-content-around align-items-center mb-4">
                                <!-- Checkbox -->
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" value="" id="remember" name="remember" />
                                    <label class="form-check-label" for="remember">Remember me</label>
                                </div>
                                <a href="requestPassword">Forgot password?</a>
                            </div>

                            <!-- Submit button -->
                            <div class="d-flex gap-3 mb-4">
                                <button type="submit" class="btn btn-primary btn-lg flex-grow-1 px-4">Sign in</button>
                                <a class="btn btn-primary btn-lg flex-grow-1 px-4" style="background-color: #DB4437"
                                   href="https://accounts.google.com/o/oauth2/auth?client_id=232698013044-v74r2vag33o2c2jtv2636thsakksvns4.apps.googleusercontent.com&redirect_uri=http://localhost:9999/ZoneTech_Web/GoogleLoginHandler&response_type=code&scope=email%20profile%20openid&access_type=offline&prompt=consent">
                                    <i class="fab fa-google me-2"></i>Continue with Google
                                </a>


                            </div>

                            <div class="divider d-flex align-items-center my-4">
                                <p class="text-center fw-bold mx-3 mb-0 text-muted">OR</p>
                            </div>

                            <a href="Register.jsp" class="btn btn-outline-primary btn-lg btn-block w-100">Register</a>
                        </form>
                    </div>
                </div>
            </div>
        </section>
        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <!-- MDB JS -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/mdb-ui-kit/7.1.0/mdb.min.js"></script>
    </body>
</html>
