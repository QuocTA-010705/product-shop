<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <meta charset="UTF-8">
        <title>Products</title>

        <%@include file="components/boostrap_libs.jspf" %>

        <style>

            body{
                background:#f5f5f5;
            }

            .product-container{
                padding:30px 60px;
                background:aliceblue;
            }


            .filter-bar{
                background:white;
                padding:18px 22px;
                border-radius:12px;
                margin-bottom:25px;
                display:flex;
                gap:25px;
                align-items:center;
                flex-wrap:wrap;
                box-shadow:0 3px 10px rgba(0,0,0,0.08);
            }

            .filter-group{
                display:flex;
                align-items:center;
                gap:10px;
            }

            .filter-group label{
                font-weight:600;
                font-size:14px;
            }

            /* INPUT */

            .filter-group input[type="number"]{
                width:120px;
                padding:7px 10px;
                border-radius:8px;
                border:1px solid #dcdcdc;
                outline:none;
                transition:0.2s;
            }

            .filter-group input[type="number"]:focus{
                border-color:#1aa36f;
                box-shadow:0 0 0 2px rgba(26,163,111,0.15);
            }

            /* SELECT */

            .filter-group select{
                padding:7px 10px;
                border-radius:8px;
                border:1px solid #dcdcdc;
                outline:none;
                transition:0.2s;
            }

            .filter-group select:focus{
                border-color:#1aa36f;
                box-shadow:0 0 0 2px rgba(26,163,111,0.15);
            }

            /* CHECKBOX */

            .filter-group input[type="checkbox"]{
                width:16px;
                height:16px;
                cursor:pointer;
            }

            /* BUTTON */

            .filter-btn{
                background:#1aa36f;
                border:none;
                color:white;
                padding:8px 20px;
                border-radius:10px;
                font-weight:500;
                transition:0.2s;
            }

            .filter-btn:hover{
                background:#158a5d;
                transform:translateY(-1px);
            }


            .product-grid{
                display:grid;
                grid-template-columns: repeat(auto-fill,minmax(220px,1fr));
                gap:25px;
            }

            .product-card{
                width:250px;
                background:white;
                border-radius:8px;
                overflow:hidden;
                box-shadow:0 2px 8px rgba(0,0,0,0.08);
                transition:all 0.25s ease;
                position:relative;
            }

            .product-card:hover{
                transform:translateY(-4px);
                box-shadow:0 6px 14px rgba(0,0,0,0.12);
            }

            .product-img{
                width:100%;
                height:250px;
                object-fit:cover;
            }

            .product-body{
                padding:12px;
            }

            .product-name{
                font-size:15px;
                font-weight:600;
                height:40px;
                overflow:hidden;
            }

            .product-link{
                text-decoration:none;
                color:inherit;
                display:block;
            }

            .product-link:hover{
                text-decoration:none;
                color:inherit;
            }

            .product-price{
                margin-top:8px;
                color:#1aa36f;
                font-weight:bold;
                font-size:16px;
            }

            /* DISCOUNT BADGE */

            .discount-badge{
                position:absolute;
                top:10px;
                right:10px;
                background:#1aa36f;
                color:white;
                padding:4px 8px;
                font-size:13px;
                font-weight:600;
                border-radius:4px;
            }

        </style>

    </head>

    <body>

        <%@include file="components/header.jspf" %>
        <%@include file="components/cart.jspf" %>
        <div class="product-container">

            <h2>Products</h2>


            <form method="get" action="products">

                <div class="filter-bar">

                    <div class="filter-group">

                        <label>Price:</label>

                        <input type="number" name="minPrice"
                               value="${param.minPrice}" placeholder="Min">

                        <span>-</span>

                        <input type="number" name="maxPrice"
                               value="${param.maxPrice}" placeholder="Max">

                    </div>

                    <div class="filter-group">

                        <label>Discount:</label>

                        <input type="checkbox" name="discount"
                               value="yes"
                               <c:if test="${param.discount == 'yes'}">checked</c:if>>

                               <span>On Sale</span>

                        </div>

                        <div class="filter-group">

                            <label>Sort Price:</label>

                            <select name="sortPrice">

                                <option value="">Default</option>

                                <option value="asc"
                                <c:if test="${param.sortPrice == 'asc'}">selected</c:if>>
                                    Low → High
                                </option>

                                <option value="desc"
                                <c:if test="${param.sortPrice == 'desc'}">selected</c:if>>
                                    High → Low
                                </option>

                            </select>

                        </div>

                        <button type="submit" class="filter-btn">
                            Apply
                        </button>

                    </div>

                </form>

            

                <div class="product-grid">

                <c:forEach var="product" items="${requestScope.productList}">

                    <a class="product-link"
                       href="${pageContext.request.contextPath}/product_detail?id=${product.productId}">

                        <div class="product-card">

                            <c:if test="${product.discount > 0}">
                                <div class="discount-badge">
                                    -${product.discount}%
                                </div>
                            </c:if>

                            <img class="product-img"
                                 src="${pageContext.request.contextPath}${product.productImage}"
                                 onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/sanPham/altImage.png';">

                            <div class="product-body">

                                <div class="product-name">
                                    ${product.productName}
                                </div>

                                <div class="product-price">
                                    <fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫
                                </div>

                            </div>

                        </div>

                    </a>

                </c:forEach>

            </div>

            <c:if test="${empty requestScope.productList}">
                <div style="padding:40px;text-align:center;color:#888;">
                    No products available
                </div>
            </c:if>

        </div>

    </body>
</html>
```
