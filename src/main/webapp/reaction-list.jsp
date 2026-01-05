<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>
        <c:choose>
            <c:when test="${not empty video}">
                Reactions for: ${video.title}
            </c:when>
            <c:otherwise>
                Video reactions
            </c:otherwise>
        </c:choose>
    </title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h1 { margin-bottom: 10px; }
        table { border-collapse: collapse; width: 100%; margin-top: 10px; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        th { background: #f5f5f5; }
        .badge { padding: 2px 6px; border-radius: 4px; font-size: 12px; }
        .like { background: #e0f7e9; color: #0a7c3a; }
        .dislike { background: #fde0e0; color: #b71c1c; }
        .info { margin-bottom: 10px; color: #555; }
        .error { margin-bottom: 10px; color: #b71c1c; }
    </style>
</head>
<body>

<h1>
    <c:choose>
        <c:when test="${not empty video}">
            Reactions for: ${video.title} (ID: ${videoId})
        </c:when>
        <c:otherwise>
            Video reactions
        </c:otherwise>
    </c:choose>
</h1>

<c:if test="${not empty error}">
    <p class="error">${error}</p>
</c:if>

<c:if test="${empty videoId}">
    <p class="info">
        No specific video selected. Please open this page with
        a <code>?videoId=...</code> parameter from a video.
    </p>
</c:if>

<p>
    Likes: <strong><c:out value="${likeCount}" default="0"/></strong> |
    Dislikes: <strong><c:out value="${dislikeCount}" default="0"/></strong>
</p>

<c:if test="${empty reactions}">
    <p>No reactions yet.</p>
</c:if>

<c:if test="${not empty reactions}">
    <table>
        <thead>
        <tr>
            <th>User ID</th>
            <th>Reaction</th>
            <th>Created at</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="r" items="${reactions}">
            <tr>
                <td>${r.userId}</td>
                <td>
                    <c:choose>
                        <c:when test="${r.raction}">
                            <span class="badge dislike">Dislike</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge like">Like</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>${r.createdAt}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</c:if>

</body>
</html>
