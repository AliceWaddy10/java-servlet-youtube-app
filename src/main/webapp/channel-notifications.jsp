<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Notifications - ${channel.name}</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        body {
            background-color: #f9f9f9;
            font-family: 'Roboto', Arial, sans-serif;
        }
        .notif-wrapper {
            max-width: 900px;
            margin: 24px auto;
        }
        .notif-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }
        .notif-header h3 {
            margin: 0;
            font-weight: 500;
        }
        .notif-item {
            display: flex;
            gap: 12px;
            padding: 10px 12px;
            border-radius: 10px;
            background-color: #fff;
            border: 1px solid #e5e5e5;
            margin-bottom: 4px;
            cursor: pointer;
        }
        .notif-item:hover {
            background-color: #f0f0f0;
        }
        .notif-avatar-wrapper {
            flex-shrink: 0;
        }
        .notif-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            background: #ddd;
            display: block;
        }
        .notif-avatar-placeholder {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #ddd;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .notif-content-main {
            flex: 1;
        }
        .notif-title-line {
            font-size: 14px;
        }
        .notif-title-line span.actor-name {
            font-weight: 500;
        }
        .notif-title-line span.video-title {
            font-weight: 500;
        }
        .notif-time {
            font-size: 12px;
            color: #606060;
        }
        .notif-thumb-wrapper {
            flex-shrink: 0;
        }
        .notif-thumbnail {
            width: 80px;
            height: 45px;
            border-radius: 4px;
            object-fit: cover;
            background: #ccc;
            display: block;
        }
    </style>
</head>
<body>

<div class="notif-wrapper">
    <div class="notif-header">
        <h3>Notifications</h3>
        <i class="bi bi-gear"></i>
    </div>

    <c:if test="${empty notifications}">
        <div class="alert alert-secondary">No notifications yet.</div>
    </c:if>

    <c:forEach var="n" items="${notifications}">
        <div class="notif-item"
             <c:if test="${n.videoId != null}">
                 onclick="window.location='${pageContext.request.contextPath}/watch?id=${n.videoId}'"
             </c:if>
        >

            <!-- Avatar -->
            <div class="notif-avatar-wrapper">
                <c:choose>
                    <c:when test="${n.actorChannelId != null}">
                        <img class="notif-avatar"
                             src="${pageContext.request.contextPath}/channel/profile?id=${n.actorChannelId}"
                             alt="avatar"
                             onerror="this.onerror=null;this.style.display='none';
                                      this.parentElement.innerHTML='<div class=&quot;notif-avatar-placeholder&quot;><i class=&quot;bi bi-person-circle&quot;></i></div>';">

                    </c:when>
                    <c:when test="${n.actorUserId != null}">

                        <img class="notif-avatar"
                             src="${pageContext.request.contextPath}/user/profile-image?id=${n.actorUserId}"
                             alt="avatar"
                             onerror="this.onerror=null;this.style.display='none';
                                      this.parentElement.innerHTML='<div class=&quot;notif-avatar-placeholder&quot;><i class=&quot;bi bi-person-circle&quot;></i></div>';">

                    </c:when>
                    <c:otherwise>
                        <div class="notif-avatar-placeholder">
                            <i class="bi bi-person-circle"></i>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Text -->
            <div class="notif-content-main">
                <div class="notif-title-line">
                    <c:set var="actor" value="${empty n.actorName ? 'Someone' : n.actorName}"/>
                    <c:choose>
                        <c:when test="${n.type == 'VIDEO_LIKE'}">
                            <span class="actor-name">${actor}</span> liked your video
                            <c:if test="${not empty n.videoTitle}">

                                <span class="video-title"> "${n.videoTitle}"</span>.
                            </c:if>
                        </c:when>
                        <c:when test="${n.type == 'SUBSCRIBE'}">
                            <span class="actor-name">${actor}</span> subscribed to your channel.
                        </c:when>
                        <c:when test="${n.type == 'COMMENT'}">
                            <span class="actor-name">${actor}</span> commented on your video
                            <c:if test="${not empty n.videoTitle}">

                                <span class="video-title"> "${n.videoTitle}"</span>.
                            </c:if>
                        </c:when>
                        <c:when test="${n.type == 'REPLY'}">
                            <span class="actor-name">${actor}</span> replied to your comment
                            <c:if test="${not empty n.videoTitle}">
                                on <span class="video-title"> "${n.videoTitle}"</span>.
                            </c:if>
                        </c:when>
                        <c:when test="${n.type == 'COMMENT_LIKE'}">
                            <span class="actor-name">${actor}</span> liked your comment
                            <c:if test="${not empty n.videoTitle}">
                                on <span class="video-title"> "${n.videoTitle}"</span>.
                            </c:if>
                        </c:when>
                        <c:otherwise>
                            <span class="actor-name">${actor}</span> did something: ${n.type}.
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="notif-time">
                    ${n.createdAt}
                </div>
            </div>

            <!-- Video thumbnail -->
            <div class="notif-thumb-wrapper">
                <c:if test="${n.videoId != null}">
                    <img class="notif-thumbnail"
                         src="${pageContext.request.contextPath}/thumbnail?id=${n.videoId}"
                         alt="thumbnail"
                         onerror="this.onerror=null;this.style.display='none';">
                </c:if>
            </div>

        </div>
    </c:forEach>
</div>

</body>
</html>
