<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>

    <head>

        <meta charset="UTF-8">
        <title>MyShop</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>
            body {
                background: #f5f5f5; /* Đổi từ aliceblue sang màu xám nhạt cho đồng bộ */
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            /* HERO SECTION */
            .hero {
                margin-top: 0; /* Sát lên trên cho hiện đại */
                background-image: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), url('images/hero.png');
                background-size: cover;
                background-position: center;
                height: 450px;
                display: flex;
                align-items: center;
                justify-content: center;
                text-align: center;
                color: white;
            }

            .hero h1 {
                font-size: 48px;
                font-weight: 700;
                text-shadow: 0 2px 10px rgba(0,0,0,0.3);
            }

            .hero-btn {
                margin-top: 25px;
                background: #1aa36f;
                border: none;
                color: white;
                padding: 12px 35px;
                font-size: 18px;
                border-radius: 10px;
                font-weight: 600;
                transition: 0.3s;
                box-shadow: 0 4px 15px rgba(26,163,111,0.3);
            }

            .hero-btn:hover {
                background: #158a5d;
                transform: translateY(-3px);
                color: white;
            }

            /* SECTION TITLES */
            .section h2 {
                color: #333;
                font-weight: 700;
                position: relative;
                margin-bottom: 30px;
                padding-bottom: 10px;
            }

            .section h2::after {
                content: "";
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 60px;
                height: 3px;
                background: #1aa36f;
            }

            /* FEATURE BOX (Sửa cho giống Filter Bar) */
            .feature-box {
                background: white;
                padding: 30px 20px;
                border-radius: 12px;
                box-shadow: 0 3px 10px rgba(0,0,0,0.08);
                transition: 0.3s;
                border-bottom: 3px solid transparent;
                height: 100%;
            }

            .feature-box:hover {
                transform: translateY(-5px);
                border-bottom: 3px solid #1aa36f;
            }

            .feature-box h4 {
                color: #1aa36f;
                font-weight: 600;
                margin-bottom: 15px;
            }

            
            .product-card {
                background: white;
                border-radius: 8px;
                overflow: hidden;
                box-shadow: 0 2px 8px rgba(0,0,0,0.08);
                transition: all 0.25s ease;
                position: relative;
                border: none; 
                padding: 0;   
                margin-bottom: 20px;
            }

            .product-card:hover {
                transform: translateY(-4px);
                box-shadow: 0 6px 14px rgba(0,0,0,0.12);
            }

            .product-img {
                width: 100%;
                height: 300px; 
                object-fit: cover;
                border-radius: 0;
            }

            .product-name {
                padding-left: 10px;
                font-size: 15px;
                font-weight: 600;
                color: #333;
                height: 45px;
                overflow: hidden;
                display: -webkit-box;
                -webkit-line-clamp: 2;
                -webkit-box-orient: vertical;
            }

            
            .product-card .btn-success {
                margin: 0 12px 15px 12px;
                background: #1aa36f;
                border: none;
                border-radius: 8px;
                font-weight: 500;
            }

            .product-card .btn-success:hover {
                background: #158a5d;
            }

            /* CĂN CHỈNH KHOẢNG CÁCH */
            .container {
                padding-top: 40px;
                padding-bottom: 40px;
            }

            h2.text-center {
                margin-top: 20px;
                margin-bottom: 40px !important;
            }
        </style>

    </head>

    <body>

        <%@include file="components/header.jspf" %>

        <c:if test="${param.ms == 'login'}">

            <div class="alert alert-success text-center mt-3">
                Login successfully
            </div>

        </c:if>


        <!-- HERO -->

        <div class="hero">

            <div class="hero-content">

                <h1 style="text-align: center">Welcome to MyShop</h1>

                <p style="text-align: center">Discover amazing products with the best prices</p>

                <a href="${pageContext.request.contextPath}/products"
                   class="btn hero-btn">

                    Shop Now

                </a>

            </div>

        </div>


        <!-- ABOUT -->

        <div class="section">

            <h2 style="text-align: center">Welcome to our store</h2>

            <p style="text-align: center">

                We provide high quality products with affordable prices.
                Browse our product catalog and discover the best deals today.

            </p>

        </div>


        <!-- FEATURES -->

        <div class="container">

            <div class="row text-center mb-5">

                <div class="col-md-4">

                    <div class="feature-box">

                        <h4>High Quality</h4>

                        <p>
                            All products are carefully selected to ensure quality.
                        </p>

                    </div>

                </div>

                <div class="col-md-4">

                    <div class="feature-box">

                        <h4>Best Price</h4>

                        <p>
                            We offer competitive prices and special discounts.
                        </p>

                    </div>

                </div>

                <div class="col-md-4">

                    <div class="feature-box">

                        <h4>Fast Delivery</h4>

                        <p>
                            Quick and reliable shipping for all your orders.
                        </p>

                    </div>

                </div>

            </div>

        </div>

        <div class="container mt-5">

            <h2 class="text-center mb-4">Featured Products</h2>

            <div class="row">

                <c:forEach var="p" items="${featuredProducts}">

                    <div class="col-md-3">

                        <div class="product-card">

                            <img class="product-img"
                                 src="${pageContext.request.contextPath}${p.productImage}">

                            <div class="product-name">
                                ${p.productName}
                            </div>

                            <a href="${pageContext.request.contextPath}/product_detail?id=${p.productId}"
                               class="btn btn-sm btn-success mt-2">

                                View

                            </a>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </div>

        <div class="container mt-5">

            <h2 class="text-center mb-4">Best Seller</h2>

            <div class="row">

                <c:forEach var="p" items="${bestSellerProducts}">

                    <div class="col-md-3">

                        <div class="product-card">

                            <img class="product-img"
                                 src="${pageContext.request.contextPath}${p.productImage}">

                            <div class="product-name">
                                ${p.productName}
                            </div>

                            <a href="${pageContext.request.contextPath}/product_detail?id=${p.productId}"
                               class="btn btn-sm btn-success mt-2">

                                View

                            </a>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </div>
    </body>
</html>