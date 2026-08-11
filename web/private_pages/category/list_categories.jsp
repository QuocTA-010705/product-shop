<%-- 
    Document   : list_categories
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
    <title>List of Categories</title>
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
            font-weight: 600;
            border-bottom: 2px solid #ddd !important;
            color: #555;
        }

        .table-custom td,
        .table-custom th{
            vertical-align: middle !important;
        }

        .td-actions{
            white-space: nowrap;
        }
    </style>
</head>

<body class="containerBody">

    <%@include file="../../components/menu.jspf" %>

<h1 style="font-size: 30px; margin-top: 40px">List of categories</h1>

<c:if test="${unAuth == 'not_allowed'}">
    <div class="alert alert-danger">
        You're not allowed to do this!
    </div>
</c:if>

<c:if test="${not empty requestScope.err}">
    <div class="alert alert-danger" style="margin: 20px">
        ${requestScope.err}
    </div>
</c:if>

<c:if test="${not empty requestScope.ms}">
    <div class="alert alert-success" style="margin: 20px">
        ${requestScope.ms}
    </div>
</c:if>
<c:if test="${param.ms == 'add_success'}">
    <div class="alert alert-success" style="margin: 20px">
        You added successfully
    </div>
</c:if>
<c:if test="${param.ms == 'update_success'}">
    <div class="alert alert-success" style="margin: 20px">
        You updated successfully
    </div>
</c:if>

<div class="table-responsive">
    <table class="table table-bordered table-hover table-custom">
        <thead>
            <tr>
                <th style="width: 120px;">Type ID</th>
                <th style="width: 250px;">Category name</th>
                <th>Memo</th>
                <th style="width: 200px;">Actions</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="category" items="${requestScope.categoryList}">
                <tr>
                    <td>${category.typeId}</td>
                    <td>${category.categoryName}</td>
                    <td>${category.memo}</td>

                    <td class="td-actions">
                        <a class="btn btn-primary btn-sm"
                           href="category_manage?action=update&id=${category.typeId}">
                            Update
                        </a>

                        <form action="category_manage?action=delete"
                              method="post"
                              style="display:inline;"
                              onsubmit="return confirm('Delete this category?');">
                            <input type="hidden" name="id" value="${category.typeId}">
                            <button type="submit"
                                    class="btn btn-danger btn-sm">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty requestScope.categoryList}">
                <tr>
                    <td colspan="4" class="text-center text-muted" style="padding:20px;">
                        No categories found.
                    </td>
                </tr>
            </c:if>

        </tbody>
    </table>
</div>

</body>
</html>