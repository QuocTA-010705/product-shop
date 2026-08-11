<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>403 - Access Denied</title>

    <style>
        body{
            font-family: Arial, sans-serif;
            background:#f4f6f9;
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
            margin:0;
        }

        .container{
            background:white;
            padding:40px;
            border-radius:12px;
            text-align:center;
            width:420px;
            box-shadow:0 8px 20px rgba(0,0,0,0.1);
        }

        .container img{
            width:200px;
            margin-bottom:20px;
        }

        h1{
            font-size:60px;
            color:#e74c3c;
            margin:0;
        }

        h2{
            margin:10px 0;
        }

        p{
            color:#666;
        }

        .btn{
            display:inline-block;
            margin-top:20px;
            padding:10px 20px;
            background:#1aa36f;
            color:white;
            text-decoration:none;
            border-radius:6px;
            transition:0.2s;
        }

        .btn:hover{
           background:#148a5c;
        }

    </style>
</head>

<body>

<div class="container">

    <img src="${pageContext.request.contextPath}/images/error.avif" alt="403 error">

    <h1>403</h1>

    <h2>Access Forbidden</h2>

    <p>You don't have permission to access this page.</p>
    <c:if test="${sessionScope.account.roleInSystem == 0}">
        <a class="btn" href="${pageContext.request.contextPath}/home.jsp">
        Back to Home
    </a>
    </c:if>
    <c:if test="${sessionScope.account.roleInSystem !=0}">
        <a class="btn" href="${pageContext.request.contextPath}/private_pages/home/index.jsp">
        Back to Home
    </a>
    </c:if>
    

</div>

</body>
</html>