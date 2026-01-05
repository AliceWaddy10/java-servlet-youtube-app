<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Subscriptions</title>
    <!-- Bootstrap 5 (header.jsp also loads Bootstrap, but this keeps it available early in <head>) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">

    <%@ include file="header.jsp" %>

    <div class="container mt-4">

        <h2 class="mb-3">My Subscriptions</h2>

        <c:if test="${not empty msg}">
            <div class="alert alert-info">${msg}</div>
        </c:if>

        <c:if test="${empty subs}">
            <div class="alert alert-warning">
                You are not subscribed to any channels yet.
            </div>
        </c:if>

        <c:if test="${not empty subs}">
            <div class="list-group">
                <c:forEach var="s" items="${subs}">
                    <div class="list-group-item d-flex align-items-center justify-content-between">
                        <div class="d-flex align-items-center">
                            <!-- Small avatar from channel.profile -->
                            <img src="${pageContext.request.contextPath}/channel/profile?id=${s.channelId}"
                                 onerror="this.style.display='none';"
                                 class="rounded-circle me-3"
                                 style="width:32px;height:32px;object-fit:cover;" />

                            <div>
                                <a href="${pageContext.request.contextPath}/channel?id=${s.channelId}">
                                    <strong>${s.channelName}</strong>
                                </a>
                                <div class="text-muted small">
                                    Subscribed at: ${s.createdAt}
                                </div>
                            </div>
                        </div>

                        <a href="${pageContext.request.contextPath}/user/subscriptions?action=delete&channelId=${s.channelId}"
                           class="btn btn-sm btn-outline-danger">
                            Unsubscribe
                        </a>
                    </div>
                </c:forEach>
            </div>
        </c:if>

    </div>

    <!-- Bootstrap bundle (header.jsp already includes it, but keeping this is harmless if you prefer to remove it from header.jsp later) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
