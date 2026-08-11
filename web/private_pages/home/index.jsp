<%-- 
    Document   : index.jsp
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <%@include file="../../components/boostrap_libs.jspf" %>
    <title>Product Management</title>

    <style>
        .welcome-container {
            text-align: center;
            margin-top: 80px;
        }
        .welcome-title {
            font-size: 40px;
            font-weight: bold;
        }
        .welcome-sub {
            font-size: 18px;
            color: gray;
            margin-top: 10px;
            margin-bottom: 40px;
        }
        .btn-area {
            display: flex;
            justify-content: center;
            gap: 20px;
        }
    </style>
</head>

<body class="container-fluid">

    <%@include file="../../components/menu.jspf" %>

    <!-- Alert messages -->
    <c:if test="${param.ms == 'login'}">
        <div class="alert alert-success text-center mt-3">
            Login successfully
        </div>
    </c:if>

    <c:if test="${param.ms == 'not_allowed'}">
        <div class="alert alert-danger text-center mt-3">
            You're not allowed to do this!
        </div>
    </c:if>

    <!-- Welcome Section -->
    <div class="welcome-container">

        <div class="welcome-title">
            Welcome 
            <c:if test="${not empty sessionScope.account}">
                ${sessionScope.account.account}
            </c:if>
            !
        </div>

        <div class="welcome-sub">
            Product & Category Management System
        </div>

        <div class="btn-area">
            <a href="list_products" class="btn btn-primary btn-lg">
                Manage Products
            </a>
            <c:if test="${sessionScope.account.roleInSystem == 1}">
                <a href="list_accounts" class="btn btn-danger btn-lg">
                Manage Accounts
            </a>
            </c:if>
            <a href="list_categories" class="btn btn-success btn-lg">
                Manage Categories
            </a>
        </div>

    </div>

</body>
</html> 