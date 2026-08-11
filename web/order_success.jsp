<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">
    <title>Order Success</title>

    <%@include file="components/boostrap_libs.jspf" %>

    <style>

        body{
            background:aliceblue;
        }

        .success-box{

            max-width:600px;
            margin:120px auto;
            background:white;

            padding:40px;
            border-radius:10px;

            text-align:center;

            box-shadow:0 4px 15px rgba(0,0,0,0.08);
        }

        .success-icon{

            font-size:70px;
            color:#1aa36f;
            margin-bottom:20px;
        }

        .success-title{

            font-size:28px;
            font-weight:600;
            color:#1aa36f;
        }

        .success-text{

            margin-top:10px;
            color:#666;
        }

        .btn-group{

            margin-top:30px;
        }

        .btn-shop{

            background:#1aa36f;
            color:white;
            padding:10px 25px;
            border-radius:6px;
        }

        .btn-shop:hover{
            background:#158a5d;
        }

    </style>

</head>

<body>

<%@include file="components/header.jspf" %>

<div class="success-box">

    <div class="success-icon">
        ✔
    </div>

    <div class="success-title">
        Order Placed Successfully!
    </div>

    <div class="success-text">
        Thank you for shopping with us.
        Your order has been successfully placed.
    </div>

    <div class="btn-group">

        <a href="${pageContext.request.contextPath}/products"
           class="btn btn-shop">

            Continue Shopping

        </a>

        <a href="${pageContext.request.contextPath}/orders"
           class="btn btn-outline-secondary">

            View My Orders

        </a>

    </div>

</div>

</body>
</html>