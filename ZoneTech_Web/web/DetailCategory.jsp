<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${categoryName}</title>
    <link type="text/css" rel="stylesheet" href="css/bootstrap.min.css"/>
    <link type="text/css" rel="stylesheet" href="css/style.css"/>
</head>
<body>
    <jsp:include page="HomePage/Header.jsp"/>
    
    <div class="container">
        <h2 style="margin: 30px 0 20px 0;">${categoryName}</h2>
        <div class="row">
            <c:forEach var="prod" items="${productList}">
                <div class="col-md-3 col-sm-6 mb-4">
                    <div class="card h-100">
                        <img class="card-img-top" src="${prod.image}" alt="${prod.name}" style="height:180px;object-fit:cover;">
                        <div class="card-body">
                            <h5 class="card-title">${prod.name}</h5>
                            <p class="card-text" style="color:#e74c3c;font-weight:bold;">${prod.price}</p>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
    <jsp:include page="HomePage/Footer.jsp"/>
</body>
</html> 