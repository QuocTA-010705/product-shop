<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>User Login</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                margin:0;
                height:100vh;
                display:flex;
                justify-content:center;
                align-items:center;
                background:#e5e5e5;
                font-family: 'Segoe UI', sans-serif;
            }

            .login-container{
                width:900px;
                max-width:95%;
                height:480px;
                background:white;
                border-radius:10px;
                overflow:hidden;
                display:flex;
                box-shadow:0 20px 45px rgba(0,0,0,0.2);
            }

            /* LEFT LOGIN */

            .login-left{
                width:50%;
                padding:50px;
                display:flex;
                flex-direction:column;
                justify-content:center;
            }

            .login-left h2{
                font-weight:600;
                margin-bottom:30px;
            }

            .form-control{
                height:45px;
                border-radius:8px;
                margin-bottom:15px;
            }

            .btn-login{
                height:45px;
                border-radius:8px;
                background:#1aa36f;
                border:none;
                font-weight:600;
            }

            .btn-login:hover{
                background:#169160;
            }

            /* RIGHT PANEL */

            .login-right{
                width:50%;
                background:linear-gradient(135deg,#39c28f,#1aa36f);
                color:white;
                display:flex;
                flex-direction:column;
                justify-content:center;
                align-items:center;
                text-align:center;
                padding:40px;
            }

            .login-right h2{
                font-weight:600;
                margin-bottom:15px;
            }

            .signup-btn{
                margin-top:20px;
                padding:10px 25px;
                border-radius:20px;
                border:none;
                background:#2ecc98;
                color:white;
            }

            .signup-btn:hover{
                background:#27b785;
            }

            .social{
                margin-top:20px;
            }

            .social i{
                margin:0 8px;
                font-size:18px;
            }

            .alert{
                margin-top:15px;
            }

        </style>
    </head>

    <body>

        <div class="login-container">

            <!-- LEFT -->
            <div class="login-left">

                <h1 class="text-center " >Signin</h1>

                <form action="login" method="POST">

                    <input type="text"
                           class="form-control"
                           placeholder="Username"
                           name="userName"
                           required>

                    <input type="password"
                           class="form-control"
                           placeholder="Password"
                           name="pass"
                           required>

                    <button type="submit" class="btn btn-login btn-block">
                        Signin
                    </button>

                    <c:if test="${not empty requestScope.err}">
                        <div class="alert alert-danger text-center">
                            ${requestScope.err}
                        </div>
                    </c:if>
                    <c:if test="${not empty requestScope.error}">
                        <div class="alert alert-danger text-center">
                            ${requestScope.error}
                        </div>
                    </c:if>

                    <c:if test="${param.ms == 'logout'}">
                        <div class="alert alert-success text-center">
                            Logout successfully
                        </div>
                    </c:if>

                    <c:if test="${param.ms == 'forbidden'}">
                        <div class="alert alert-danger text-center">
                            You're unauthorized to access this site, please login!
                        </div>
                    </c:if>

                </form>

            </div>

            <!-- RIGHT -->
            <div class="login-right">

                <h2>Welcome back!</h2>

                <p>
                    Welcome back! We are so happy to have you here.
                    It's great to see you again.
                </p>

                <button class="signup-btn">
                    <a href="register.jsp">No account yet? Signup.</a>
                </button>

            </div>

        </div>

    </body>
</html>