<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <title>Select Mode</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                height:100vh;
                display:flex;
                justify-content:center;
                align-items:center;
                background:linear-gradient(135deg,#e8f7f1,#f3f7f5);
                font-family:Segoe UI, sans-serif;
            }

            /* card */

            .option-card{
                width:420px;
                padding:45px 40px;
                background:white;
                border-radius:14px;
                box-shadow:0 20px 45px rgba(0,0,0,0.12);
                text-align:center;
            }

            /* title */

            .option-title{
                font-size:26px;
                font-weight:700;
                color:#1aa36f;
            }

            .option-sub{
                font-size:14px;
                color:#777;
                margin-bottom:25px;
            }

            /* button */

            .btn-option{
                width:100%;
                margin-top:15px;
                height:48px;
                font-weight:600;
                border-radius:8px;
                transition:all 0.25s ease;
            }

            /* user button */

            .btn-user{
                background:#1aa36f;
                color:white;
                border:none;
            }

            .btn-user:hover{
                background:#158a5d;
                transform:translateY(-2px);
            }

            /* admin button */

            .btn-admin{
                background:white;
                border:2px solid #1aa36f;
                color:#1aa36f;
            }

            .btn-admin:hover{
                background:#1aa36f;
                color:white;
                transform:translateY(-2px);
            }

            /* divider */

            .divider{
                margin:25px 0;
                height:1px;
                background:#eee;
            }

        </style>

    </head>

    <body>

        <div class="option-card">

            <div class="option-title">
                MyShop System
            </div>

            <div class="option-sub">
                Choose how you want to access the system
            </div>

            <form action="loginOption" method="POST">

                <button class="btn btn-option btn-user"
                        name="option"
                        value="user">

                    🛍 Go to User Store

                </button>

                <button class="btn btn-option btn-admin"
                        name="option"
                        value="admin">

                    ⚙ Admin Dashboard

                </button>

            </form>

        </div>

    </body>
</html>