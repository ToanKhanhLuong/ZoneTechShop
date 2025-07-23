<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Kết quả giao dịch</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" 
              integrity="sha512-z3gLpd7yknf1YoNbCzqRKc4qyor8gaKU1qmn+CShxbuBusANI9QpRohGBreCFkKxLhei6S9CQXFEbbKuqLg0DA==" 
              crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="css/transaction-result.css">
    </head>
    <body>
        <div class="transaction-container">
            <!-- Giao dịch thành công -->
            <c:if test="${transResult}">
                <div class="status-icon-wrapper">
                    <div class="status-icon success">
                        <i class="fas fa-check"></i>
                    </div>
                </div>
                <h1 class="transaction-title success">
                    Giao dịch thành công!
                </h1>
                <p class="transaction-message">
                    Đơn hàng của bạn đã được xử lý thành công. Chúng tôi sẽ liên hệ với bạn sớm nhất có thể.
                </p>
                <div class="divider"></div>
                <p class="transaction-message">
                    Vui lòng để ý số điện thoại của nhân viên tư vấn:
                </p>
                <a href="tel:0353923012" class="phone-number">
                    <i class="fas fa-phone"></i>
                    0353923012
                </a>
                <br>
                <a href="CartControl?action=view" class="action-button">
                    <i class="fas fa-shopping-cart"></i>
                    Tiếp tục mua hàng
                </a>
            </c:if>

            <!-- Giao dịch thất bại -->
            <c:if test="${transResult == false}">
                <div class="status-icon-wrapper">
                    <div class="status-icon error">
                        <i class="fas fa-times"></i>
                    </div>
                </div>
                <h1 class="transaction-title error">
                    Giao dịch thất bại!
                </h1>
                <p class="transaction-message">
                    Rất tiếc, đơn hàng của bạn không thể được xử lý. Vui lòng thử lại hoặc liên hệ với chúng tôi để được hỗ trợ.
                </p>
                <div class="divider"></div>
                <p class="transaction-message">
                    Cảm ơn quý khách đã sử dụng dịch vụ của chúng tôi.<br>
                    Liên hệ tổng đài để được tư vấn:
                </p>
                <a href="tel:0353923012" class="phone-number">
                    <i class="fas fa-phone"></i>
                    0353923012
                </a>
                <br>
                <a href="CartControl?action=view" class="action-button">
                    <i class="fas fa-arrow-left"></i>
                    Quay lại giỏ hàng
                </a>
            </c:if>

            <!-- Đang xử lý giao dịch -->
            <c:if test="${transResult == null}">
                <div class="status-icon-wrapper">
                    <div class="status-icon pending">
                        <i class="fas fa-clock"></i>
                    </div>
                </div>
                <h1 class="transaction-title pending">
                    Đang xử lý đơn hàng...
                </h1>
                <p class="transaction-message">
                    Chúng tôi đã tiếp nhận đơn hàng của bạn và đang trong quá trình xử lý. Xin hãy kiên nhẫn chờ đợi.
                </p>
                <div class="divider"></div>
                <p class="transaction-message">
                    Vui lòng để ý số điện thoại của nhân viên tư vấn:
                </p>
                <a href="tel:0353923012" class="phone-number">
                    <i class="fas fa-phone"></i>
                    0353923012
                </a>
                <br>
                <a href="CartControl?action=view" class="action-button">
                    <i class="fas fa-arrow-left"></i>
                    Quay lại giỏ hàng
                </a>
            </c:if>
        </div>

        <script>
            // Add some interactive effects
            document.addEventListener('DOMContentLoaded', function() {
                // Add entrance animation
                const container = document.querySelector('.transaction-container');
                container.style.opacity = '0';
                container.style.transform = 'translateY(50px)';
                
                setTimeout(() => {
                    container.style.transition = 'all 0.8s cubic-bezier(0.25, 0.46, 0.45, 0.94)';
                    container.style.opacity = '1';
                    container.style.transform = 'translateY(0)';
                }, 100);

                // Add click effect to buttons
                const buttons = document.querySelectorAll('.action-button, .phone-number');
                buttons.forEach(button => {
                    button.addEventListener('click', function(e) {
                        // Create ripple effect
                        const ripple = document.createElement('span');
                        const rect = this.getBoundingClientRect();
                        const size = Math.max(rect.width, rect.height);
                        const x = e.clientX - rect.left - size / 2;
                        const y = e.clientY - rect.top - size / 2;
                        
                        ripple.style.cssText = `
                            position: absolute;
                            width: ${size}px;
                            height: ${size}px;
                            left: ${x}px;
                            top: ${y}px;
                            background: rgba(255, 255, 255, 0.5);
                            border-radius: 50%;
                            transform: scale(0);
                            animation: ripple 0.6s linear;
                            pointer-events: none;
                        `;
                        
                        this.appendChild(ripple);
                        
                        setTimeout(() => {
                            ripple.remove();
                        }, 600);
                    });
                });
            });

            // Add CSS for ripple animation
            const style = document.createElement('style');
            style.textContent = `
                @keyframes ripple {
                    to {
                        transform: scale(4);
                        opacity: 0;
                    }
                }
            `;
            document.head.appendChild(style);
        </script>
    </body>
</html>