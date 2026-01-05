<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="notification-panel">

    <h3>Notifications</h3>

    <c:if test="${empty notifications}">
        <p>No notifications</p>
    </c:if>

    <c:forEach var="n" items="${notifications}">
        <div class="notification-item ${!n.read ? 'unread' : ''}">
            <div class="thumb">
                <a href="${pageContext.request.contextPath}/watch?id=${n.videoId}">
                    <img src="${pageContext.request.contextPath}/thumbnail?id=${n.videoId}"
                         alt="thumb" width="120" height="68">
                </a>
            </div>

            <div class="info">
                <div class="title">
                    <strong>${n.channelName}</strong> uploaded: ${n.videoTitle}
                </div>
                <div class="meta">
                    ${n.timeAgo}
                </div>
            </div>
        </div>
        <hr/>
    </c:forEach>
</div>

<style>
.notification-panel {
    width: 420px;
    max-height: 600px;
    overflow-y: auto;
    background: #fff;
    border: 1px solid #ddd;
}
.notification-item {
    display: flex;
    padding: 8px;
}
.notification-item.unread {
    background-color: #eef3ff; /* light blue like dot */
}
.notification-item .thumb {
    margin-right: 8px;
}
.notification-item .info .title {
    font-size: 14px;
}
.notification-item .info .meta {
    font-size: 12px;
    color: #666;
}
</style>
