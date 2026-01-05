<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create Channel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <%@ include file="header.jsp" %>

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0">Create Channel</h4>
                    </div>
                    <div class="card-body">

                        <c:if test="${not empty msg}">
                            <div class="alert alert-danger">${msg}</div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/channel-create" method="post">
                            <div class="mb-3">
                                <label class="form-label">Channel Name</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Description</label>
                                <textarea name="description" class="form-control" rows="3"></textarea>
                            </div>

                            <button type="submit" class="btn btn-primary w-100">Create</button>
                        </form>

                        <div class="mt-3">
                            <a href="${pageContext.request.contextPath}/channels">&laquo; Back to channels</a>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
