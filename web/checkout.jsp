<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>

        <meta charset="UTF-8">
        <title>Checkout</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                background:aliceblue!important;
            }

            .checkout-container{
                background:white;
                margin:40px auto;
                padding:35px;
                max-width:1100px;
                border-radius:8px;
                box-shadow:0 2px 10px rgba(0,0,0,0.05);
            }

            .checkout-title{
                font-size:24px;
                font-weight:600;
                color:#1aa36f;
                margin-bottom:25px;
            }

            .checkout-table{
                width:100%;
                border-collapse:collapse;
            }

            .checkout-table th{
                background:#f7f7f7;
                padding:12px;
                text-align:left;
                font-weight:600;
            }

            .checkout-table td{
                padding:12px;
                border-bottom:1px solid #eee;
            }

            .product-img{
                width:70px;
                border-radius:5px;
                border:1px solid #eee;
            }

            .product-info{
                display:flex;
                align-items:center;
                gap:10px;
            }

            .total-box{
                margin-top:20px;
                text-align:right;
            }

            .total-price{
                font-size:22px;
                color:#1aa36f;
                font-weight:bold;
            }

            .shipping-box{
                margin-top:35px;
            }

            .shipping-title{
                font-size:20px;
                font-weight:600;
                margin-bottom:15px;
            }

            .place-order{
                margin-top:30px;
                text-align:right;
            }

            .btn-order{
                background:#1aa36f;
                color:white;
                padding:12px 35px;
                font-weight:500;
                border:none;
            }

            .btn-order:hover{
                background:#158a5d;
            }

        </style>

    </head>

    <body>

        <%@include file="components/header.jspf" %>
        <%@include file="components/cart.jspf" %>


        <div class="checkout-container">

            <div class="checkout-title">
                Checkout
            </div>


            <form method="get"
                  action="${pageContext.request.contextPath}/order">

                <input type="hidden" name="action" value="place">
                <input type="hidden" name="checkoutType" value="${checkoutType}">

                <table class="checkout-table">

                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Total</th>
                    </tr>


                    <!-- SINGLE PRODUCT -->

                    <c:if test="${checkoutType == 'single'}">

                        <tr>

                            <td>

                                <div class="product-info">

                                    <img class="product-img"
                                         src="${pageContext.request.contextPath}${product.productImage}"
                                         onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/sanPham/altImage.png';">

                                    <span>
                                        ${product.productName}
                                    </span>

                                </div>

                                <input type="hidden" name="productId" value="${product.productId}">
                                <input type="hidden" name="quantity" value="${quantity}">

                            </td>

                            <td>
                                <fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫
                            </td>

                            <td>
                                ${quantity}
                            </td>

                            <td>
                                <fmt:formatNumber value="${product.price * quantity}" pattern="#,###"/> ₫
                            </td>

                        </tr>

                    </c:if>



                    <!-- CART PRODUCTS -->

                    <c:if test="${checkoutType == 'cart'}">

                        <c:set var="grandTotal" value="0"/>

                        <c:forEach var="c" items="${cartList}">

                            <tr>

                                <td>

                                    <div class="product-info">

                                        <img class="product-img"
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
                                    ${c.quantity}
                                </td>

                                <td>
                                    <fmt:formatNumber value="${c.productId.price * c.quantity}" pattern="#,###"/> ₫
                                </td>

                            </tr>

                            <c:set var="grandTotal"
                                   value="${grandTotal + (c.productId.price * c.quantity)}"/>

                        </c:forEach>

                    </c:if>

                </table>



                <div class="total-box">

                    <c:if test="${checkoutType == 'single'}">

                        <div class="total-price">

                            Total:
                            <fmt:formatNumber value="${product.price * quantity}" pattern="#,###"/> ₫

                        </div>

                    </c:if>


                    <c:if test="${checkoutType == 'cart'}">

                        <div class="total-price">

                            Total:
                            <fmt:formatNumber value="${grandTotal}" pattern="#,###"/> ₫

                        </div>

                    </c:if>

                </div>



                <div class="shipping-box">

                    <div class="shipping-title">
                        Shipping Information
                    </div>

                    <div class="row">

                        <div class="col-md-6">

                            <label>Receiver Name</label>

                            <input type="text"
                                   name="receiver"
                                   class="form-control"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label>Phone</label>

                            <input type="text"
                                   name="phone"
                                   class="form-control"
                                   required>

                        </div>

                    </div>


                    <div style="margin-top:15px">

                        <label>Address</label>

                        <textarea name="address"
                                  class="form-control"
                                  rows="3"
                                  required></textarea>

                    </div>

                </div>



                <div class="place-order">

                    <button type="submit"
                            class="btn btn-order">

                        Place Order

                    </button>

                </div>


            </form>

        </div>


    </body>
</html>