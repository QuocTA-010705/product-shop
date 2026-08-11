<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Order Details - ${orderId}</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>
            body {
                background: aliceblue !important;
                font-family: 'Segoe UI', sans-serif;
            }

            .detail-container {
                max-width: 1100px;
                margin: 40px auto;
                background: white;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.06);
            }

            .detail-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
                border-bottom: 2px solid #f1f1f1;
                padding-bottom: 15px;
            }

            .detail-title {
                font-size: 24px;
                font-weight: 600;
                color: #1aa36f;
            }

            /* Table Style dùng lại từ Cart */
            .detail-table {
                width: 100%;
                border-collapse: collapse;
            }

            .detail-table th {
                background: #f5f7f6;
                padding: 14px;
                text-align: left;
                font-weight: 600;
            }

            .detail-table td {
                padding: 14px;
                border-bottom: 1px solid #eee;
                vertical-align: middle;
            }

            .product-info {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .product-img {
                width: 60px;
                height: 60px;
                object-fit: cover;
                border-radius: 6px;
                border: 1px solid #eee;
            }

            .price-text {
                color: #d32f2f;
                font-weight: 500;
            }

            .total-section {
                margin-top: 30px;
                text-align: right;
                padding-top: 20px;
                border-top: 2px solid #f1f1f1;
            }

            .final-price {
                font-size: 22px;
                font-weight: 700;
                color: #1aa36f;
            }

            .btn-back {
                background: #666;
                color: white;
                padding: 8px 20px;
                border-radius: 6px;
                text-decoration: none;
                transition: 0.3s;
            }

            .btn-back:hover {
                background: #444;
                color: white;
            }
        </style>
    </head>
    <body>
        <%@include file="components/header.jspf" %>

        <div class="detail-container">
            <div class="detail-header">
                <div class="detail-title">
                    Order Details: <span style="color: #333;">#${orderId}</span>
                </div>
                <a href="orders" class="btn-back">
                    <i class="fas fa-arrow-left"></i> Back to List
                </a>
            </div>

            <table class="detail-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Unit Price</th>
                        <th>Quantity</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                <c:set var="orderTotal" value="0" />

                <c:forEach var="d" items="${detailList}">
                    <tr>
                        <td>
                            <div class="product-info">
                                <img class="product-img" 
                                     src="${pageContext.request.contextPath}${d.products.productImage}"
                                     onerror="this.src='${pageContext.request.contextPath}/images/altImage.png';">
                                <div>
                                    <div style="font-weight: 600;">${d.products.productName}</div>
                                    <small class="text-muted">ID: ${d.products.productId}</small>
                                </div>
                            </div>
                        </td>
                        <td class="price-text">
                    <fmt:formatNumber value="${d.price}" pattern="#,###"/> ₫
                    </td>
                    <td>x ${d.quantity}</td>
                    <td class="price-text" style="font-weight: 600;">
                    <fmt:formatNumber value="${d.price * d.quantity}" pattern="#,###"/> ₫
                    </td>
                    </tr>
                    <c:set var="orderTotal" value="${orderTotal + (d.price * d.quantity)}" />
                </c:forEach>
                </tbody>
            </table>

            <div class="total-section">
                <span style="font-size: 18px; color: #666;">Total Amount:</span>
                <span class="final-price">
                    <fmt:formatNumber value="${orderTotal}" pattern="#,###"/> ₫
                </span>
            </div>
        </div>
    </body>
</html>