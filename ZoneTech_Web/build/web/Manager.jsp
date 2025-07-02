<%-- 
    Document   : Manager
    Created on : Jun 1, 2025, 10:15:25 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <span class="product-price">
            <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/> ₫
        </span>
    </body>
</html>
