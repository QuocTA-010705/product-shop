<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Your Ordered List</title>
        <%@include file="components/boostrap_libs.jspf" %>
        <style>
            body {
                background: aliceblue!important;
                font-family: 'Segoe UI', sans-serif;
            }
            .order-container {
                max-width: 1150px;
                margin: 40px auto;
                background: white;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.06);
            }
            .order-title {
                font-size: 24px;
                font-weight: 600;
                margin-bottom: 25px;
                color: #1aa36f;
                display: flex;
                align-items: center;
                gap: 10px;
            }
            .order-table {
                width: 100%;
                border-collapse: collapse;
            }
            .order-table th {
                background: #f5f7f6;
                padding: 14px;
                text-align: left;
                font-weight: 600;
                color: #333;
                border-bottom: 2px solid #1aa36f;
            }
            .order-table td {
                padding: 14px;
                border-bottom: 1px solid #eee;
                vertical-align: middle;
                font-size: 14px;
            }
            /* Status labels */
            .status-badge {
                padding: 5px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
            }
            .status-pending {
                background: #fff4e5;
                color: #ff9800;
            }
            .status-completed {
                background: #e8f5e9;
                color: #2e7d32;
            }

            .order-id {
                font-weight: 600;
                color: #1aa36f;
            }
            .total-val {
                font-weight: 600;
                color: #d32f2f;
            }
        </style>
    </head>
    <body>
        <%@include file="components/header.jspf" %>

        <div class="order-container">
            <div class="order-title">
                <i class="fas fa-clipboard-list"></i> Your Ordered List
            </div>

            <table class="order-table">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Recipient</th>
                        <th>Address</th>
                        <th>Phone</th>
                        <th>Date</th>
                        <th>Total Value</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${orderList}">
                        <tr>
                            <td class="order-id">
                                <a style="text-decoration: none; color: #1aa36f" href="order_detail?id=${o.orderId}">${o.orderId}</a>
                            </td>
                            <td>${o.custName}</td>
                            <td>${o.custAddr}</td>
                            <td>${o.custPhone}</td>
                            <td>
                                <fmt:formatDate value="${o.deliveDate}" pattern="dd-MM-yyyy HH:mm"/>
                            </td>
                            <td class="total-val">
                                <fmt:formatNumber value="${o.totalValue}" pattern="#,###"/> ₫
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${o.ordState == 0}">
                                        <span class="status-badge status-pending">Pending</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge status-completed">Success</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty orderList}">
                        <tr>
                            <td colspan="7" class="text-center" style="padding: 50px;">
                                <p>You haven't placed any orders yet.</p>
                                <a href="home" class="btn btn-success">Go Shopping</a>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </body>
</html>