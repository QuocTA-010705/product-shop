<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Add new account</title>

    <%@include file="../../components/boostrap_libs.jspf" %>

    <style>
        .containerBody{
            margin: 0 auto;
            padding: 0 50px;
        }

        .form-wrapper{
            max-width: 800px;
            margin: 30px auto;
        }

        .panel{
            border: 1px solid #ddd;
        }

        .panel-heading{
            font-weight: 600;
            font-size: 18px;
        }
    </style>
</head>

<body class="containerBody">

    <%@include file="../../components/menu.jspf" %>

<div class="form-wrapper">

    <div class="panel panel-default">
        <div class="panel-heading">
            Add a new account
        </div>

        <div class="panel-body">

            <c:if test="${not empty requestScope.err}">
                <div class="alert alert-danger">
                    ${requestScope.err}
                </div>
            </c:if>

            <c:set var="f" value="${requestScope.form}" />

            <form class="form-horizontal" method="post" action="account_manage?action=add">

                <div class="form-group">
                    <label class="control-label col-sm-3">Account</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" name="account"
                               placeholder="Enter account" required
                               value="${f.account}">
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">Password</label>
                    <div class="col-sm-9">
                        <input type="password" class="form-control" name="pass"
                               placeholder="Enter password" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">Last name</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" name="lastName"
                               placeholder="Last name" value="${f.lastName}">
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">First name</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" name="firstName"
                               placeholder="First name" required value="${f.firstName}">
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">Phone number</label>
                    <div class="col-sm-9">
                        <input type="text" class="form-control" name="phone"
                               placeholder="Phone" value="${f.phone}">
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">Birth Day</label>
                    <div class="col-sm-9">
                        <fmt:formatDate value="${f.birthday}" pattern="yyyy-MM-dd" var="bday"/>
                        <input type="date" class="form-control" name="birthday"
                               value="${bday}">
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">Gender</label>
                    <div class="col-sm-9">
                        <label class="radio-inline">
                            <input type="radio" name="gender" value="true"
                                   ${f.gender == true || empty f ? "checked" : ""}> Male
                        </label>
                        <label class="radio-inline">
                            <input type="radio" name="gender" value="false"
                                   ${f.gender == false ? "checked" : ""}> Female
                        </label>
                    </div>
                </div>

                <div class="form-group">
                    <label class="control-label col-sm-3">Role in System</label>
                    <div class="col-sm-9">
                        <select class="form-control" name="roleInSystem">
                            <option value="1" ${f.roleInSystem == 1 ? "selected" : ""}>Administrator</option>
                            <option value="2" ${f.roleInSystem == 2 || empty f ? "selected" : ""}>Staff</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <div class="col-sm-offset-3 col-sm-9">
                        <div class="checkbox">
                            <label>
                                <input name="isUse" type="checkbox"
                                       ${f.isUse == true ? "checked" : ""}>
                                Is active
                            </label>
                        </div>
                    </div>
                </div>

                <hr>

                <div class="form-group">
                    <div class="col-sm-offset-3 col-sm-9">
                        <button type="submit" class="btn btn-primary">
                            Submit
                        </button>
                        <a href="list_accounts" class="btn btn-default">
                            Cancel
                        </a>
                    </div>
                </div>

            </form>

        </div>
    </div>

</div>

</body>
</html>