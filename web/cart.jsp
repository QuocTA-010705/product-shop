<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>

    <head>

        <meta charset="UTF-8">
        <title>Your Cart</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                background:aliceblue!important;
            }

            /* container */

            .cart-container{
                max-width:1100px;
                margin:40px auto;
                background:white;
                padding:30px;
                border-radius:10px;
                box-shadow:0 4px 15px rgba(0,0,0,0.06);
                overflow:hidden;
            }

            /* title */

            .cart-title{
                font-size:24px;
                font-weight:600;
                margin-bottom:25px;
                color:#1aa36f;
            }

            /* table */

            .cart-table{
                width:100%;
                border-collapse:collapse;
            }

            .cart-table th{
                background:#f5f7f6;
                padding:14px;
                text-align:left;
                font-weight:600;
            }

            .cart-table td{
                padding:14px;
                border-bottom:1px solid #eee;
                vertical-align:middle;
            }

            /* product */

            .cart-product{
                display:flex;
                align-items:center;
                gap:12px;
            }

            .cart-img{
                width:65px;
                border-radius:6px;
                border:1px solid #eee;
            }

            /* quantity */

            .quantity-input{
                width:70px;
            }

            /* remove button */

            .remove-btn{
                color:#666;
                text-decoration:none;
                font-weight:500;
                padding:5px 10px;
                border-radius:4px;
                transition:0.2s;
            }

            .remove-btn:hover{
                background:#f1f1f1;
                color:#1aa36f;
            }

            /* total */

            .cart-total{
                text-align:right;
                font-size:20px;
                margin-top:20px;
                font-weight:600;
            }
            .btn-update{
                color: #fff;
                background-color: #1aa36f;
                border-style: none;
            }
            /* checkout */

            .checkout-btn{
                margin-top:20px;
                float:right;
                background:#1aa36f;
                color:white;
                padding:10px 25px;
                border:none;
                border-radius:6px;
                transition:0.2s;
            }

            .checkout-btn:hover{
                background:#158a5d;
            }

        </style>

    </head>

    <body>

        <%@include file="components/header.jspf" %>

        <div class="cart-container">

            <div class="cart-title">
                Your Shopping Cart
            </div>

            <table class="cart-table">

                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th>Action</th>
                </tr>

                <c:set var="total" value="0"/>

                <c:forEach var="c" items="${cartList}">

                    <tr>

                        <td>

                            <div class="cart-product">

                                <img class="cart-img"
                                     src="${pageContext.request.contextPath}${c.productId.productImage}"
                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/sanPham/altImage.png';">

                                <span>
                                    ${c.productId.productName}
                                </span>

                            </div>

                        </td>

                        <td>

                            <fmt:formatNumber value="${c.productId.price}" pattern="#,###"/> ₫

                        </td>

                        <td>

                            <form action="${pageContext.request.contextPath}/cart" method="post">

                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="cartId" value="${c.cartId}">

                                <input class="quantity-input"
                                       type="number"
                                       name="quantity"
                                       value="${c.quantity}"
                                       min="1">

                                <button class="btn btn-sm btn-update">
                                    Update
                                </button>

                            </form>

                        </td>

                        <td>

                            <fmt:formatNumber value="${c.productId.price * c.quantity}" pattern="#,###"/> ₫

                            <c:set var="total"
                                   value="${total + (c.productId.price * c.quantity)}"/>

                        </td>

                        <td>

                            <a class="remove-btn"
                               href="${pageContext.request.contextPath}/cart?action=remove&cartId=${c.cartId}">
                                Remove
                            </a>

                        </td>

                    </tr>

                </c:forEach>

            </table>

            <div class="cart-total">

                Total:

                <fmt:formatNumber value="${total}" pattern="#,###"/> ₫

            </div>

            <form action="${pageContext.request.contextPath}/order" method="get">

                <input type="hidden" name="action" value="cart">

                <button class="checkout-btn">
                    Proceed to Checkout
                </button>

            </form>

        </div>

    </body>

</html>