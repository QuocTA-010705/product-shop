<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <meta charset="UTF-8">
        <title>Product Detail</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                background:aliceblue!important;
            }

            /* container */

            .product-container{
                background:white;
                margin:40px auto;
                padding:35px;
                max-width:1100px;
                border-radius:8px;
                box-shadow:0 2px 10px rgba(0,0,0,0.05);
            }

            .product-layout{
                display:flex;
                gap:40px;
            }

            /* image */

            .product-img{
                width:420px;
                border-radius:6px;
                border:1px solid #eee;
            }

            /* info */

            .product-info{
                flex:1;
            }

            .product-name{
                font-size:24px;
                font-weight:600;
                margin-bottom:10px;
            }

            /* price */

            .price-box{
                background:#eef8f3;
                padding:15px;
                border-radius:6px;
                margin:20px 0;
            }

            .product-price{
                font-size:30px;
                color:#1aa36f;
                font-weight:bold;
            }

            .discount{
                margin-left:10px;
                color:white;
                background:#1aa36f;
                padding:3px 8px;
                border-radius:4px;
                font-size:14px;
            }

            /* brief */

            .product-brief{
                color:#666;
                margin-top:10px;
                line-height:1.5;
            }

            /* quantity */

            .quantity-box{
                display:flex;
                align-items:center;
                gap:10px;
                margin-top:20px;
            }

            .quantity-box input{
                width:70px;
                text-align:center;
            }

            /* buttons */

            .action-buttons{
                margin-top:30px;
                display:flex;
                gap:15px;
            }

            .btn-add{
                border:1px solid #1aa36f;
                color:#1aa36f;
                background:#eaf7f1;
                padding:10px 25px;
                font-weight:500;
            }

            .btn-buy{
                background:#1aa36f;
                color:white;
                padding:10px 30px;
                font-weight:500;
            }

            .btn-buy:hover{
                background:#158a5d;
            }


            .product-detail-info{
                margin-top:20px;
            }

            .product-detail-table{
                width:100%;
                border-collapse:collapse;
            }

            .product-detail-table th{
                width:220px;
                background:#f7f7f7;
                padding:12px;
                text-align:left;
                font-weight:600;
            }

            .product-detail-table td{
                padding:12px;
            }


            .recently-viewed{
                margin-top:50px;
            }

            .recent-title{
                font-size:20px;
                font-weight:600;
                margin-bottom:20px;
                color:#1aa36f;
            }

            .recent-list{
                display:flex;
                gap:20px;
                overflow-x:auto;
            }

            .recent-card{
                width:180px;
                background:white;
                border:1px solid #eee;
                border-radius:6px;
                padding:10px;
                text-align:center;
                transition:0.2s;
                position:relative;
            }

            .recent-discount{
                position:absolute;
                top:6px;
                right:6px;
                background:#1aa36f;
                color:white;
                font-size:12px;
                font-weight:600;
                padding:3px 6px;
                border-radius:3px;
            }

            .recent-card:hover{
                box-shadow:0 3px 10px rgba(0,0,0,0.08);
                transform:translateY(-3px);
            }

            .recent-card img{
                width:100%;
                object-fit:cover;
                border-radius:4px;
            }

            .recent-name{
                font-size:14px;
                margin-top:8px;
                height:38px;
                overflow:hidden;
            }

            .recent-price{
                color:#1aa36f;
                font-weight:600;
                margin-top:5px;
            }

        </style>

    </head>

    <body>

        <%@include file="components/header.jspf" %>
        <%@include file="components/cart.jspf" %>


        <div class="product-container">

            <div class="product-layout">

                <div>

                    <img class="product-img"
                         src="${pageContext.request.contextPath}${product.productImage}"
                         onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/sanPham/altImage.png';">

                </div>

                <div class="product-info">

                    <div class="product-name">
                        ${product.productName}
                    </div>

                    <div class="price-box">

                        <span class="product-price">
                            <fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫
                        </span>

                        <span class="discount">
                            -${product.discount}%
                        </span>

                    </div>

                    <div class="product-brief">
                        ${product.brief}
                    </div>

                    <form method="post">

                        <input type="hidden" name="productId" value="${product.productId}">

                        <div class="quantity-box">
                            <label>Số lượng:</label>

                            <input type="number"
                                   name="quantity"
                                   value="1"
                                   min="1"
                                   class="form-control">
                        </div>

                        <div class="action-buttons">

                            <button type="submit"
                                    formaction="${pageContext.request.contextPath}/cart?action=add"
                                    class="btn btn-add">
                                Thêm vào giỏ
                            </button>

                            <button type="submit"
                                    formaction="${pageContext.request.contextPath}/order?action=single"
                                    class="btn btn-buy">
                                Mua ngay
                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </div>



        <div class="product-container product-detail-info">

            <div class="recent-title">
                Thông tin chi tiết sản phẩm
            </div>

            <table class="product-detail-table">

                <tr>
                    <th>Mã sản phẩm</th>
                    <td>${product.productId}</td>
                </tr>

                <tr>
                    <th>Tên sản phẩm</th>
                    <td>${product.productName}</td>
                </tr>

                <tr>
                    <th>Giá</th>
                    <td>
                        <fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫
                    </td>
                </tr>

                <tr>
                    <th>Giảm giá</th>
                    <td>${product.discount}%</td>
                </tr>

                <tr>
                    <th>Mô tả</th>
                    <td>${product.brief}</td>
                </tr>

            </table>

        </div>



        <div class="product-container recently-viewed">

            <div class="recent-title">
                Recently Viewed Products
            </div>

            <div class="recent-list">

                <c:forEach var="p" items="${viewedProducts}">

                    <a href="product_detail?id=${p.productId}" style="text-decoration:none; color:black;">

                        <div class="recent-card">

                            <c:if test="${p.discount > 0}">
                                <div class="recent-discount">
                                    -${p.discount}%
                                </div>
                            </c:if>

                            <img src="${pageContext.request.contextPath}${p.productImage}"
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/sanPham/altImage.png';">

                            <div class="recent-name">
                                ${p.productName}
                            </div>

                            <div class="recent-price">
                                <fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫
                            </div>

                        </div>

                    </a>

                </c:forEach>

            </div>

        </div>

    </body>
</html>
```
