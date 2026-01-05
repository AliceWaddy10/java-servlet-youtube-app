<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Account settings</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f9f9f9;
            margin: 0;
        }
        .wrapper {
            max-width: 800px;
            margin: 40px auto;
            background: #fff;
            border-radius: 8px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        h1 {
            margin-bottom: 16px;
        }
        .info-row {
            margin-bottom: 8px;
            font-size: 14px;
        }
        .status {
            padding: 10px 12px;
            border-radius: 4px;
            margin: 16px 0;
            font-weight: 500;
        }
        .status.active {
            background: #e8f5e9;
            color: #2e7d32;
        }
        .status.deactivated {
            background: #ffebee;
            color: #c62828;
        }
        form {
            margin: 8px 0;
        }
        button {
            padding: 8px 16px;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-size: 14px;
        }
        .btn-deactivate {
            background: #d32f2f;
            color: #fff;
        }
        .btn-reactivate {
            background: #1976d2;
            color: #fff;
        }
        .msg {
            margin-bottom: 12px;
            padding: 8px 10px;
            background: #e3f2fd;
            border-radius: 4px;
            font-size: 13px;
        }
        a.back-link {
            display: inline-block;
            margin-top: 16px;
            font-size: 14px;
            text-decoration: none;
            color: #1976d2;
        }
    </style>
</head>
<body>

<div class="wrapper">
    <h1>Account settings</h1>

    <c:if test="${not empty msg}">
        <div class="msg">${msg}</div>
    </c:if>

    <c:if test="${empty loginuser}">
        <p>You must be logged in.</p>
        <a href="${pageContext.request.contextPath}/login">Go to login</a>
    </c:if>

    <c:if test="${not empty loginuser}">
        <div class="info-row"><strong>Username:</strong> ${loginuser.username}</div>
        <div class="info-row"><strong>Email:</strong> ${loginuser.email}</div>

        <c:choose>
            <c:when test="${loginuser.deactivate}">
                <div class="status deactivated">
                    <i class="fas fa-user-slash"></i>
                    Your account is currently deactivated.
                </div>

                <form action="${pageContext.request.contextPath}/account-deactivate" method="post">
                    <input type="hidden" name="userId" value="${loginuser.userId}">
                    <input type="hidden" name="deactivate" value="0">
                    <button class="btn-reactivate" type="submit">
                        Reactivate my account
                    </button>
                </form>
            </c:when>

            <c:otherwise>
                <div class="status active">
                    <i class="fas fa-user"></i>
                    Your account is active.
                </div>

                <!-- THIS IS YOUR FORM, VALID & WORKING -->
                <form action="${pageContext.request.contextPath}/account-deactivate"
                      method="post"
                      onsubmit="return confirm('Are you sure you want to deactivate your account?');">
                    <input type="hidden" name="userId" value="${loginuser.userId}">
                    <input type="hidden" name="deactivate" value="1">
                    <button class="btn-deactivate" type="submit">
                        Deactivate my account
                    </button>
                </form>
            </c:otherwise>
        </c:choose>

        <a class="back-link"
           href="${pageContext.request.contextPath}/user">
            &larr; Back to Home
        </a>
    </c:if>
</div>

</body>
</html>
