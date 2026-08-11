<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add new category</title>
    <style>
        .containerBody { margin: 0 auto; padding: 0 50px; }
    </style>
    <%@include file="../../components/boostrap_libs.jspf" %>
</head>
<body class="containerBody">

    <%@include file="../../components/menu.jspf" %>

    <h1 style="font-size: 30px; margin: 40px 0px 20px 20px;">
        Update category
    </h1>

    <c:if test="${not empty requestScope.err}">
        <div class="alert alert-danger" style="margin: 20px;">
            ${requestScope.err}
        </div>
    </c:if>

    <form class="form-horizontal" method="post" action="category_manage?action=update">

        <div class="form-group">
            <label class="control-label col-sm-2" for="categoryName" style="font-size: 18px">
                Category <br/> name:
            </label>
            <div class="col-sm-7">
                <input type="hidden" name="id" value="${ca.typeId}">
                <input type="text" class="form-control"
                       id="categoryName"
                       name="categoryName"
                       value="${ca.categoryName}"
                       >
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-2" for="memo" style="font-size: 18px">
                Memo:
            </label>
            <div class="col-sm-7">
                <textarea class="form-control"
                          id="memo"
                          name="memo"
                          rows="4"
                          >${ca.memo}</textarea>
            </div>
        </div>

        <div class="form-group">
            <div class="col-sm-offset-2 col-sm-10">
                <button type="submit" class="btn btn-primary">Save</button>
            </div>
        </div>

    </form>

</body>
</html>