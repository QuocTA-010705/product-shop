<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>   
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Create product</title>
    <%@include file="../../components/boostrap_libs.jspf" %>
        <style>
            .wrapper {
                padding: 40px 0;
            }
            .card-box {
                max-width: 650px;
                margin: 0 auto;
                background: #fff;
                padding: 25px;
                border-radius: 10px;
                box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            }
            .card-title {
                font-size: 26px;
                font-weight: 600;
                margin-bottom: 20px;
            }
            .btn-row {
                margin-top: 20px;
            }
        </style>
    </head>

    <body>
    <%@include file="../../components/menu.jspf" %>

        <div class="wrapper">
            <div class="card-box">

                <div class="card-title">Update the Product</div>

                <c:if test="${not empty requestScope.err}">
                    <div class="alert alert-danger">
                        ${requestScope.err}
                    </div>
                </c:if>

                <form method="post" action="product_manage?action=update">

                    <div class="form-group">
                        <label>Product ID</label>
                        <input type="text" name="productId"
                               class="form-control" required value="${p.productId}">
                    </div>

                    <div class="form-group">
                        <label>Product Name</label>
                        <input type="text" name="productName"
                               class="form-control" required value="${p.productName}">
                    </div>

                    <div class="form-group">
                        <label>Image Path</label>
                        <input type="text" name="productImage"
                               class="form-control"
                               value="${p.productImage}">
                    </div>

                    <div class="form-group">
                        <label>Brief</label>
                        <textarea name="brief"
                                  class="form-control"
                                  rows="4">${p.brief}</textarea>
                    </div>

                    <div class="form-group">
                        <label>Category</label>
                        <select class="form-control" disabled>
                            <option>${p.typeId.categoryName}</option>
                        </select>
                        <input type="hidden" name="typeId" value="${p.typeId.typeId}">
                    </div>

                    <div class="form-group">
                        <label>Unit</label>
                        <input type="text" name="unit"
                               class="form-control"
                               value="${p.unit}">
                    </div>

                    <div class="form-group">
                        <label>Price</label>
                        <input type="number" name="price"
                               class="form-control"
                               required value="${p.price}">
                    </div>

                    <div class="form-group">
                        <label>Discount (%)</label>
                        <input type="number" name="discount"
                               class="form-control"
                               value="${p.discount}" min="0" max="100">
                    </div>

                    <div class="form-group">
                        <label>Posted Date</label>
                        <input type="date" name="postedDate" class="form-control" 
                               value="<fmt:formatDate value='${p.postedDate}' pattern='yyyy-MM-dd'/>">
                    </div>

                    <div class="btn-row">
                        <button type="submit" class="btn btn-primary">
                            Submit item
                        </button>
                        <a href="list_products" class="btn btn-default">
                            Cancel
                        </a>
                    </div>

                </form>

            </div>
        </div>

    </body>
</html>