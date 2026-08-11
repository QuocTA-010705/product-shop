<%-- 
    Document   : list_products
    Created on : Feb 2, 2026
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Product Management</title>
    <%@include file="../../components/boostrap_libs.jspf" %>

        <style>
            .containerBody{
                margin: 0 auto;
                padding: 0 50px;
            }

            .table-custom{
                background: #fff;
                border: 1px solid #ddd;
            }
            .table-custom thead{
                background: #f9f9f9;
            }
            .table-custom thead th{
                border-bottom: 2px solid #ddd !important;
                font-weight: 600;
                color: #555;
                white-space: nowrap;
            }
            .table-custom td, .table-custom th{
                vertical-align: middle !important;
            }

            /* ảnh gọn */
            .product-img{
                width: 150px;
                object-fit: cover;
                border: 1px solid #ddd;
                border-radius: 4px;
                background: #fff;
            }

            .brief{
                max-width: 420px;
                white-space: normal;
                word-break: break-word;
            }

            .td-actions{
                white-space: nowrap;
            }

            .tool-row{
                margin: 15px 0 10px;
            }
            .tool-row .form-inline{
                margin-right: 15px;
            }
        </style>
    </head>

    <body class="containerBody">
    <%@include file="../../components/menu.jspf" %>

        <h1 style="font-size: 30px; margin-top: 40px">List of Products</h1>

        <c:if test="${unAuth == 'not_allowed'}">
            <div class="alert alert-danger">
                You're not allowed to do this!
            </div>
        </c:if>

        <c:if test="${ms == 'updateSuccess'}">
            <div class="alert alert-success">
                You updated successfully
            </div>
        </c:if>

        <c:if test="${ms == 'deleteSuccess'}">
            <div class="alert alert-success">
                You deleted successfully
            </div>
        </c:if>
        <c:if test="${ms == 'addSuccess'}">
            <div class="alert alert-success">
                You added successfully
            </div>
        </c:if>

        <div class="tool-row">
            <form action="list_products" class="form-inline" style="display:inline-block;">
                <input type="hidden" name="action" value="search"/>
                <div class="form-group">
                    <input type="text" name="searchValue" class="form-control"
                           placeholder="Search product..."
                           value="${requestScope.searchValue}">
                </div>
                <button class="btn btn-primary">Search</button>
            </form>

            <form action="list_products" class="form-inline" style="display:inline-block;">
                <input type="hidden" name="action" value="filter">
                <div class="form-group">
                    <select name="typeId" class="form-control">
                        <option value="">All</option>
                        <c:forEach var="c" items="${requestScope.categoryList}">
                            <option value="${c.typeId}">
                                ${c.categoryName}
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <button class="btn btn-default">Filter</button>
            </form>
        </div>

        <div class="table-responsive">
            <table class="table table-bordered table-hover table-custom">
                <thead>
                    <tr>
                        <th>Product ID</th>
                        <th>Product Name</th>
                        <th>Product Image</th>
                        <th>Brief</th>
                        <th>Post Date</th>
                        <th>Unit</th>
                        <th>Price</th>
                        <th>Discount</th>
                        <th>Type ID</th>
                        <th>Account</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="product" items="${requestScope.productList}">
                        <tr>
                            <td>${product.productId}</td>
                            <td>${product.productName}</td>

                            <td>
                                <img class="product-img"
                                     src="${pageContext.request.contextPath}${product.productImage}"
                                     alt="product"
                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/images/sanPham/altImage.png';"/>
                            </td>

                            <td class="brief">${product.brief}</td>

                            <td>
                                <c:choose>
                                    <c:when test="${not empty product.postedDate}">
                                        <fmt:formatDate value="${product.postedDate}" pattern="dd/MM/yyyy"/>
                                    </c:when>
                                    <c:otherwise>-</c:otherwise>
                                </c:choose>
                            </td>

                            <td>${product.unit}</td>

                            <td>
                                <fmt:formatNumber value="${product.price}" pattern="#,###"/>
                            </td>

                            <td>${product.discount}%</td>
                            <td>${product.typeId.typeId}</td>
                            <td>${product.account.account}</td>

                            <td class="td-actions">
                                <a class="btn btn-primary btn-sm"
                                   href="product_manage?action=update&id=${product.productId}">
                                    Update
                                </a>

                                <form action="product_manage?action=delete" method="post" style="display:inline;"
                                      onsubmit="return confirm('Delete this product?');">
                                    <input type="hidden" name="id" value="${product.productId}">
                                    <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty requestScope.productList}">
                        <tr>
                            <td colspan="11" class="text-center text-muted" style="padding: 20px;">
                                No products found.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

    </body>
</html>