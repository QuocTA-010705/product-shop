<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add new category</title>

    <%@include file="../../components/boostrap_libs.jspf" %>

    <style>
        .containerBody { 
            margin: 0 auto; 
            padding: 0 50px; 
        }

        .form-wrapper{
            max-width: 700px;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        .form-title{
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 20px;
        }
    </style>
</head>

<body class="containerBody">

    <%@include file="../../components/menu.jspf" %>

<div class="form-wrapper">

    <div class="form-title">
        Add a new category
    </div>

    <c:if test="${not empty requestScope.err}">
        <div class="alert alert-danger">
            ${requestScope.err}
        </div>
    </c:if>

    <form class="form-horizontal" method="post" action="category_manage?action=add">

        <div class="form-group">
            <label class="control-label col-sm-3" for="categoryName">
                Category name
            </label>
            <div class="col-sm-9">
                <input type="text"
                       class="form-control"
                       id="categoryName"
                       name="categoryName"
                       placeholder="Enter category name"
                       required
                       maxlength="88">
                <p class="help-block text-muted">
                    Required. Maximum 88 characters.
                </p>
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-3" for="memo">
                Memo
            </label>
            <div class="col-sm-9">
                <textarea class="form-control"
                          id="memo"
                          name="memo"
                          rows="4"
                          maxlength="1000"
                          placeholder="Enter memo (optional)"></textarea>
                <p class="help-block text-muted">
                    Optional. Maximum 1000 characters.
                </p>
            </div>
        </div>

        <hr>

        <div class="form-group">
            <div class="col-sm-offset-3 col-sm-9">
                <button type="submit" class="btn btn-primary">
                    Save
                </button>
                <a href="list_categories" class="btn btn-default">
                    Cancel
                </a>
            </div>
        </div>

    </form>

</div>

</body>
</html>