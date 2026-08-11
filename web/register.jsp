<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
    <head>

        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title>User Register</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                margin:0;
                height:100vh;
                display:flex;
                justify-content:center;
                align-items:center;
                background:#e6e6e6;
            }

            .register-container{
                width:950px;
                max-width:95%;
                background:white;
                border-radius:10px;
                display:flex;
                overflow:hidden;
                box-shadow:0 20px 45px rgba(0,0,0,0.2);
            }

            /* LEFT FORM */

            .register-left{
                width:55%;
                padding:40px;
            }

            .register-left h2{
                font-weight:600;
                margin-bottom:25px;
            }

            .form-control{
                height:42px;
                margin-bottom:12px;
                border-radius:6px;
            }

            .btn-register{
                height:45px;
                border:none;
                border-radius:8px;
                background:#1aa36f;
                font-weight:600;
            }

            .btn-register:hover{
                background:#148a5c;
            }

            /* RIGHT PANEL */

            .register-right{
                width:45%;
                background:linear-gradient(135deg,#3fc395,#1aa36f);
                color:white;
                display:flex;
                flex-direction:column;
                justify-content:center;
                align-items:center;
                text-align:center;
                padding:40px;
            }

            .register-right h2{
                font-weight:600;
            }

            .login-btn{
                margin-top:20px;
                padding:10px 25px;
                border-radius:20px;
                border:none;
                background:#2ecc98;
            }

            .login-btn:hover{
                background:#28b783;
            }

        </style>

    </head>

    <body>

        <div class="register-container">

            <!-- LEFT FORM -->

            <div class="register-left">

                <h1 class="text-center">Create Account</h1>

                <form action="register" method="POST">

                    <input type="text"
                           name="account"
                           class="form-control"
                           placeholder="Username"
                           required>

                    <input type="password"
                           name="pass"
                           class="form-control"
                           placeholder="Password"
                           required>

                    <input type="text"
                           name="firstName"
                           class="form-control"
                           placeholder="First Name"
                           required>

                    <input type="text"
                           name="lastName"
                           class="form-control"
                           placeholder="Last Name"
                           required>

                    <input type="date"
                           name="birthday"
                           class="form-control"
                           required>

                    <select name="gender" class="form-control">
                        <option value="1">Male</option>
                        <option value="0">Female</option>
                    </select>

                    <input type="text"
                           name="phone"
                           class="form-control"
                           placeholder="Phone number"
                           required>

                    <button type="submit"
                            class="btn btn-register btn-block">
                        Register
                    </button>

                    <c:if test="${not empty requestScope.err}">
                        <div class="alert alert-danger" style="margin-top:10px">
                            ${requestScope.err}
                        </div>
                    </c:if>

                </form>

            </div>


            <!-- RIGHT PANEL -->

            <div class="register-right">

                <h2>Welcome!</h2>

                <p>
                    Create your account and start using the system today.
                </p>

                <a href="login.jsp">
                    <button class="login-btn">
                        Already have account? Login
                    </button>
                </a>

            </div>

        </div>

    </body>
</html>