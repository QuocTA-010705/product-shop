<%-- 
    Document   : list_accounts
    Created on : Feb 2, 2026, 3:01:55 PM
    Author     : DELL
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="fmt"  uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>List of Account</title>
    <%@include file="../../components/boostrap_libs.jspf" %>

        <style>
            .containerBody{
                margin: 0 auto;
                padding: 0 50px;
            }


            .table-custom {
                background: #fff;
                border: 1px solid #ddd;
            }

            .table-custom thead {
                background: #f9f9f9;
            }

            .table-custom thead th {
                border-bottom: 2px solid #ddd !important;
                font-weight: 600;
                color: #555;
            }

            .table-custom tbody tr:hover {
                background-color: #f5f5f5;
            }

            .table-custom td,
            .table-custom th {
                vertical-align: middle !important;
            }
        </style>
    </head>

    <body class="containerBody">

    <%@include file="../../components/menu.jspf" %>

        <c:if test="${param.ms == 'not_allowed'}">
            <div class="alert alert-danger">
                You're not allowed to do this!
            </div>
        </c:if>
        <c:if test="${param.ms == 'update_success'}">
            <div class="alert alert-success">
                 You updated successfully
            </div>
        </c:if>
        <c:if test="${param.ms == 'delete_success'}">
            <div class="alert alert-success">
                 You deleted successfully
            </div>
        </c:if>
        <c:if test="${param.ms == 'add_success'}">
            <div class="alert alert-success">
                 You added successfully
            </div>
        </c:if>

        <h1 style="font-size: 30px; margin-top: 40px">
            List of account in system
        </h1>

        <table class="table table-bordered table-hover table-custom">
            <thead>
                <tr>
                    <th>Account</th>
                    <th>Full name</th>
                    <th>Birth day</th>
                    <th>Gender</th>
                    <th>Phone</th>
                    <th>Role in system</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach var="account" items="${requestScope.accountList}">
                    <tr>
                        <td>${account.account}</td>

                        <td>${account.lastName} ${account.firstName}</td>

                        <td>
                            <c:choose>
                                <c:when test="${not empty account.birthday}">
                                    <fmt:formatDate value="${account.birthday}" pattern="dd/MM/yyyy"/>
                                </c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </td>

                        <td>${account.gender==true ? 'Male' : 'Female'}</td>

                        <td>${account.phone}</td>

                        <td>
                            ${account.roleInSystem==0 ? 'User' : account.roleInSystem==1 ? 'Admin' : 'Staff'}
                        </td>

                        <td>
                            <a class="btn btn-primary btn-sm"
                               href="account_manage?action=update&id=${account.account}">
                                Update
                            </a>

                            <form action="account_manage?action=toggle"
                                  method="post"
                                  style="display:inline;">
                                <input type="hidden" name="id"
                                       value="${account.account}">
                                <button type="submit"
                                        class="btn btn-success btn-sm">
                                    ${account.isUse==true ? 'Deactive' : 'Active'}
                                </button>
                            </form>

                            <form action="account_manage?action=delete"
                                  method="post"
                                  style="display:inline;"
                                  onsubmit="return confirm('Delete this account?');">
                                <input type="hidden" name="id"
                                       value="${account.account}">
                                <button type="submit"
                                        class="btn btn-danger btn-sm">
                                    Delete
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

    </body>
</html>