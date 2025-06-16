<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Góp ý người dùng</title>
        <meta charset="UTF-8" />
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
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
        <style>
            .emoji-rating input {
                display: none;
            }
            .emoji-rating label {
                font-size: 24px;
                cursor: pointer;
                padding: 0 5px;
            }
            .emoji-rating input:checked + label {
                color: orange;
                transform: scale(1.2);
                transition: transform 0.2s ease-in-out;
            }
            .emoji-rating label:active {
                transform: scale(1.1);
                transition: transform 0.1s ease-in-out;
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
            <i></i>
            <h6 class="mb-0"><a href="HomePage.jsp" class="text-danger" id="back">Back to Home</a></h6>
        </div>
        <div class="container mt-5 mb-5">

            <h2 class="text-center mb-4">ZoneTech CẦN HOÀN THIỆN THÊM VỀ</h2>

            <!-- Hiển thị thông báo (nếu có) từ servlet -->
            <%
                String msg = (String) request.getAttribute("msg");
                if (msg != null) {
            %>
            <div class="alert alert-info text-center">
                <%= msg %>
            </div>
            <%
                }
            %>

            <form action="FeedbackWebControl?service=feedback" method="post">

                <div class="mb-3">
                    <label class="form-label" for="design_rating">Thiết kế:</label><br>
                    <div class="emoji-rating">
                        <input type="radio" name="design_rating" value="1" id="design1"><label for="design1">😠</label>
                        <input type="radio" name="design_rating" value="2" id="design2"><label for="design2">😞</label>
                        <input type="radio" name="design_rating" value="3" id="design3"><label for="design3">😐</label>
                        <input type="radio" name="design_rating" value="4" id="design4"><label for="design4">😊</label>
                        <input type="radio" name="design_rating" value="5" id="design5"><label for="design5">😍</label>
                    </div>
                </div>

                <!-- Overall rating -->
                <div class="mb-3">
                    <label class="form-label" for="overall_rating">Tổng thể:</label><br>
                    <div class="emoji-rating">
                        <input type="radio" name="overall_rating" value="1" id="overall1"><label for="overall1">😠</label>
                        <input type="radio" name="overall_rating" value="2" id="overall2"><label for="overall2">😞</label>
                        <input type="radio" name="overall_rating" value="3" id="overall3"><label for="overall3">😐</label>
                        <input type="radio" name="overall_rating" value="4" id="overall4"><label for="overall4">😊</label>
                        <input type="radio" name="overall_rating" value="5" id="overall5"><label for="overall5">😍</label>
                    </div>
                </div>

                <!-- Comment -->
                <div class="mb-3">
                    <label class="form-label" for="comment">Ý kiến của bạn:</label>
                    <textarea class="form-control" name="comment" id="comment" rows="4" placeholder="Hãy nhập ý kiến..."></textarea>
                </div>

                <!-- Contact Info -->
                <div class="mb-3">
                    <label class="form-label" for="contact_info">Số điện thoại hoặc Email của bạn <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" name="contact_info" id="contact_info" required placeholder="VD: 0123456789 hoặc email@example.com">
                </div>

                <!-- Visit Purpose -->
                <div class="mb-3">
                    <label class="form-label" for="visit_purpose">Hôm nay, mục đích của bạn là:</label>
                    <select class="form-select" name="visit_purpose" id="visit_purpose">
                        <option value="">Chọn nội dung...</option>
                        <option value="Mua hàng">Mua hàng</option>
                        <option value="Tìm hiểu sản phẩm">Tìm hiểu sản phẩm</option>
                        <option value="Xem khuyến mãi">Xem khuyến mãi</option>
                        <option value="Khác">Khác</option>
                    </select>
                </div>

                <!-- Goal Achieved -->
                <div class="mb-3">
                    <label class="form-label" for="goal_achieved">Bạn đã hoàn thành được mục đích chưa?</label>
                    <select class="form-select" name="goal_achieved" id="goal_achieved">
                        <option value="">Chọn nội dung...</option>
                        <option value="Có">Có</option>
                        <option value="Không">Không</option>
                        <option value="Một phần">Một phần</option>
                    </select>
                </div>

                <!-- Visit Frequency -->
                <div class="mb-3">
                    <label class="form-label" for="visit_frequency">Bạn có thường xuyên truy cập website ZoneTech không?</label>
                    <select class="form-select" name="visit_frequency" id="visit_frequency">
                        <option value="">Chọn nội dung...</option>
                        <option value="Thường xuyên">Thường xuyên</option>
                        <option value="Thỉnh thoảng">Thỉnh thoảng</option>
                        <option value="Lần đầu tiên">Lần đầu tiên</option>
                    </select>
                </div>

                <!-- Submit -->
                <div class="text-center">
                    <button type="submit" class="btn btn-danger">Gửi Góp Ý</button>
                </div>
            </form>
        </div>

        <script>
            // JavaScript cho hiệu ứng rating emoji
            document.addEventListener('DOMContentLoaded', function () {
                const emojiLabels = document.querySelectorAll('.emoji-rating label');

                emojiLabels.forEach(label => {
                    label.addEventListener('click', function () {
                        // Find the corresponding radio button using the 'for' attribute
                        const inputId = this.getAttribute('for');
                        const radioButton = document.getElementById(inputId);

                        if (radioButton) {
                            // Manually check the radio button
                            radioButton.checked = true;

                            // Add 'checked' effect via CSS (handled by :checked + label rule)

                            // Optional: Add a temporary class for a click animation if desired
                            // This is mostly handled by :active now, but could be more complex here
                        }
                    });
                });

                // JavaScript để ẩn thông báo sau 5 giây
                const alertMessage = document.querySelector('.alert.alert-info');
                if (alertMessage) {
                    setTimeout(function () {
                        alertMessage.style.display = 'none';
                    }, 5000); // 5000 milliseconds = 5 seconds
                }
            });
        </script>
    </body>
</html>
