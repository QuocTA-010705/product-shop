<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Edit Account</title>
    <style>
        .containerBody{
            margin: 0 auto;
            padding: 0 50px;
        }
    </style>
    <%@include file="../../components/boostrap_libs.jspf" %>
</head>

<body class="containerBody">
    <%@include file="../../components/menu.jspf" %>

    <h1 style="font-size: 30px; margin-top: 40px; margin-left: 20px">
        Edit account
    </h1>

    
    <c:if test="${not empty requestScope.err}">
        <div class="alert alert-danger" style="margin: 20px;">
            ${requestScope.err}
        </div>
    </c:if>

    
    <form class="form-horizontal" method="post" action="${pageContext.request.contextPath}/admin/account_manage?action=update">

        <div class="form-group">
            <label class="control-label col-sm-2" for="account">Account</label>
            <div class="col-sm-10">
                <input type="text" class="form-control"
                       id="account" name="account"
                       value="${acc.account}"
                       readonly>
            </div>
        </div>

        
        <div class="form-group">
            <label class="control-label col-sm-2" for="pass">New Password</label>
            <div class="col-sm-10">
                <input type="password" class="form-control"
                       id="pass" name="pass"
                       value="${acc.pass}">
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-2" for="lastName">Last name</label>
            <div class="col-sm-10">
                <input type="text" class="form-control"
                       id="lastName" name="lastName"
                       value="${acc.lastName}">
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-2" for="firstName">First name</label>
            <div class="col-sm-10">
                <input type="text" class="form-control"
                       id="firstName" name="firstName"
                       value="${acc.firstName}" required="">
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-2" for="phone">Phone number</label>
            <div class="col-sm-10">
                <input type="text" class="form-control"
                       id="phone" name="phone"
                       value="${acc.phone}">
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-2" for="birthday">Birth Day</label>
            <div class="col-sm-10">
                <fmt:formatDate value="${acc.birthday}" pattern="yyyy-MM-dd" var="bday"/>
                <input type="date" class="form-control"
                       id="birthday" name="birthday"
                       value="${bday}">
            </div>
        </div>

        <div class="form-group">
            <label class="control-label col-sm-2">Gender</label>
            <div class="col-sm-10">
                <label class="radio-inline">
                    <input type="radio" name="gender" value="true"
                           ${acc.gender == true ? "checked" : ""}> Male
                </label>
                <label class="radio-inline">
                    <input type="radio" name="gender" value="false"
                           ${acc.gender == false ? "checked" : ""}> Female
                </label>
            </div>
        </div>

        <div class="form-group">
            <label for="roleInSystem" class="control-label col-sm-2">Role in System</label>
            <div class="col-sm-10">
                <select class="form-control" id="roleInSystem" name="roleInSystem">
                    <option value="0" ${acc.roleInSystem == 0 ? "selected" : ""}>User</option>
                    <option value="1" ${acc.roleInSystem == 1 ? "selected" : ""}>Administrator</option>
                    <option value="2" ${acc.roleInSystem == 2 ? "selected" : ""}>Staff</option>
                </select>
            </div>
        </div>

        <!-- isUse trong entity bạn là Boolean -->
        <div class="form-group">
            <div class="col-sm-offset-2 col-sm-10">
                <div class="checkbox">
                    <label>
                        <input name="isUse" value="true" type="checkbox"
                               ${acc.isUse == true ? "checked" : ""}>
                        Is active
                    </label>
                </div>
            </div>
        </div>

        <div class="form-group">
            <div class="col-sm-offset-2 col-sm-10">
                <button type="submit" class="btn btn-primary">Save</button>
                <a href="list_accounts" class="btn btn-default">Cancel</a>
            </div>
        </div>

    </form>
</body>
</html>