<%-- 
    Document   : Navigation
    Created on : May 29, 2025, 4:44:25 PM
    Author     : admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="dao.CategoryDAO" %>
<%@ page import="entity.Category" %>
<%@ page import="java.util.List" %>

<%
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> categoryList = categoryDAO.getAllCategories();
    request.setAttribute("categoryList", categoryList);
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <!-- NAVIGATION -->
        <nav id="navigation">
            <div class="container">
                <ul class="main-nav nav navbar-nav">
                    <li class="active"><a href="productList">Home</a></li>
                    
                    <c:forEach items="${categoryList}" var="category">
                        <li class="dropdown">
                            <a href="#">${category.name}</a>
                            <ul class="submenu">
                                <c:forEach items="${categoryList}" var="subCategory">
                                    <c:if test="${subCategory.category_id != category.category_id}">
                                        <li class="dropdown">
                                            <a href="#">${subCategory.name}</a>
                                            <ul class="submenu">
                                                <c:forEach items="${categoryList}" var="subSubCategory">
                                                    <c:if test="${subSubCategory.category_id != subCategory.category_id && subSubCategory.category_id != category.category_id}">
                                                        <li><a href="#">${subSubCategory.name}</a></li>
                                                    </c:if>
                                                </c:forEach>
                                            </ul>
                                        </li>
                                    </c:if>
                                </c:forEach>
                            </ul>
                        </li>
                    </c:forEach>
                </ul>
            </div>
            
        </nav>
        <!-- /NAVIGATION -->
    </body>
</html>
