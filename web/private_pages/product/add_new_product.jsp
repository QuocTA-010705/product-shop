<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:useBean id="now" class="java.util.Date" />

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Create product</title>
    <%@include file="../../components/boostrap_libs.jspf" %>

        <style>
            .wrapper {
                padding: 30px 0;
            }
            .card-box {
                max-width: 720px;
                margin: 0 auto;
                background: #fff;
                padding: 22px 24px;
                border: 1px solid #e5e5e5;
                border-radius: 8px;
            }
            .card-title {
                font-size: 22px;
                font-weight: 600;
                margin: 0 0 16px;
            }
            .btn-row {
                margin-top: 16px;
            }
            .help-block {
                margin-bottom: 0;
            }
        </style>
    </head>

    <body>
    <%@include file="../../components/menu.jspf" %>

        <div class="wrapper">
            <div class="card-box">

                <div class="card-title">Create product</div>

                <c:if test="${not empty requestScope.err}">
                    <div class="alert alert-danger">
                        ${requestScope.err}
                    </div>
                </c:if>


                <c:set var="p" value="${requestScope.p}" />


                <fmt:formatDate value="${p.postedDate}" pattern="yyyy-MM-dd" var="posted"/>
                <fmt:formatDate value="${now}" pattern="yyyy-MM-dd" var="today"/>

                <form method="post" action="product_manage?action=add" class="form-horizontal">


                    <div class="form-group">
                        <label class="control-label col-sm-3">Product ID</label>
                        <div class="col-sm-9">
                            <input type="text"
                                   name="productId"
                                   class="form-control"
                                   required
                                   maxlength="10"
                                   pattern="[A-Za-z0-9_-]{1,10}"
                                   title="1-10 ký tự: chữ/số/_/-"
                                   placeholder="VD: PRD001"
                                   value="${p.productId}">
                            <p class="help-block text-muted">Tối đa 10 ký tự (chữ/số/_/-).</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Product Name</label>
                        <div class="col-sm-9">
                            <input type="text"
                                   name="productName"
                                   class="form-control"
                                   required
                                   maxlength="500"
                                   placeholder="Enter product name"
                                   value="${p.productName}">
                            <p class="help-block text-muted">Tối đa 500 ký tự.</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Image Path</label>
                        <div class="col-sm-9">
                            <input type="text"
                                   name="productImage"
                                   class="form-control"
                                   maxlength="2000"
                                   pattern="(/.*|https?://.*)?"
                                   title="Để trống hoặc nhập đường dẫn bắt đầu bằng / hoặc http(s)://"
                                   placeholder="/images/sanPham/example.jpg"
                                   value="${p.productImage}">
                            <p class="help-block text-muted">Có thể để trống. Nếu nhập: /... hoặc http(s)://...</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Brief</label>
                        <div class="col-sm-9">
                            <textarea name="brief"
                                      class="form-control"
                                      rows="4"
                                      maxlength="2000"
                                      placeholder="Mô tả ngắn...">${p.brief}</textarea>
                            <p class="help-block text-muted">Tối đa 2000 ký tự.</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Category</label>
                        <div class="col-sm-9">
                            <select name="typeId" class="form-control" required>
                                <option value="">Select category</option>
                                <c:forEach var="c" items="${requestScope.categoryList}">
                                    <option value="${c.typeId}"
                                            <c:if test="${not empty p && not empty p.typeId && p.typeId.typeId == c.typeId}">selected</c:if>>
                                        ${c.categoryName}
                                    </option>
                                </c:forEach>
                            </select>
                            <p class="help-block text-muted">Bắt buộc chọn.</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Unit</label>
                        <div class="col-sm-9">
                            <input type="text"
                                   name="unit"
                                   class="form-control"
                                   maxlength="32"
                                   placeholder="Bộ / cái / chiếc"
                                   value="${p.unit}">
                            <p class="help-block text-muted">Tối đa 32 ký tự.</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Price</label>
                        <div class="col-sm-9">
                            <input type="number"
                                   name="price"
                                   class="form-control"
                                   required
                                   min="0"
                                   step="1"
                                   placeholder="0"
                                   value="${p.price}">
                            <p class="help-block text-muted">Số nguyên ≥ 0.</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Discount (%)</label>
                        <div class="col-sm-9">
                            <input type="number"
                                   name="discount"
                                   class="form-control"
                                   min="0"
                                   max="100"
                                   step="1"
                                   placeholder="0"
                                   value="${empty p.discount ? 0 : p.discount}">
                            <p class="help-block text-muted">0 đến 100.</p>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="control-label col-sm-3">Posted Date</label>
                        <div class="col-sm-9">
                            <input type="date"
                                   name="postedDate"
                                   class="form-control"
                                   value="${posted}"
                                   max="${today}">

                        </div>
                    </div>

                    <hr>

                    <div class="form-group btn-row">
                        <div class="col-sm-offset-3 col-sm-9">
                            <button type="submit" class="btn btn-primary">Submit item</button>
                            <a href="list_products" class="btn btn-default">Cancel</a>
                        </div>
                    </div>

                </form>

            </div>
        </div>

    </body>
</html>