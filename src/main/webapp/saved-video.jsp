<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Saved Videos</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Roboto', Arial, sans-serif;
        }

        body {
            background-color: #f9f9f9;
            color: #111;
        }

        /* ===== Layout: sidebar + main (ONLY main-wrapper scrolls) ===== */
        .layout-wrapper {
            display: flex;
            height: 100vh;
            overflow: hidden;
        }

        .sidebar-wrapper {
            flex: 0 0 240px;
            height: 100%;
        }

        .main-wrapper {
            flex: 1;
            height: 100%;
            overflow-y: auto;
            overflow-x: hidden;
        }

        /* ===== Sidebar styles (same as liked-videos.jsp) ===== */
        .sidebar {
            background: #ffffff;
            color: #111111;
            box-sizing: border-box;
            border-right: 1px solid #e5e5e5;
            height: 100%;
            overflow: hidden;
        }

        .sidebar-item {
            display: flex;
            align-items: center;
            padding: 12px 24px;
            cursor: pointer;
            font-size: 16px;
            color: #111111;
            transition: background-color .15s ease, color .15s ease;
            gap: 18px;
        }

        .sidebar-item i {
            font-size: 18px;
            min-width: 18px;
            text-align: center;
        }

        .sidebar-item span {
            display: inline-block;
        }

        .sidebar-item:hover {
            background: #f5f5f5;
        }

        .sidebar-item.active {
            background: #f5f5f5;
        }

        .sidebar-divider {
            height: 1px;
            background: #e5e5e5;
            margin: 8px 0;
        }

        .sidebar-title {
            font-size: 11px;
            text-transform: uppercase;
            color: #888888;
            padding: 8px 24px;
            letter-spacing: 0.08em;
        }

        .sidebar-sub-channel {
            display: flex;
            align-items: center;
            padding: 8px 24px;
            cursor: pointer;
            transition: background-color .15s ease;
            color: #111111;
        }

        .sidebar-sub-channel:hover {
            background: #f5f5f5;
        }

        .sidebar-sub-avatar {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            overflow: hidden;
            margin-right: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .sidebar-sub-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .sidebar-sub-name {
            font-size: 14px;
            color: #111111;
        }

        /* ===== Page content ===== */
        .page-wrapper {
            max-width: 1400px;
            margin: 24px auto;
            padding: 0 24px 40px;
        }

        h1 {
            font-size: 26px;
            margin-bottom: 8px;
        }

        .sub-title {
            color: #606060;
            font-size: 14px;
            margin-bottom: 24px;
        }

        .no-videos {
            padding: 40px 0;
            text-align: center;
            color: #606060;
        }

        .no-videos i {
            font-size: 40px;
            margin-bottom: 12px;
        }

        /* GRID OF SAVED VIDEOS */
        .video-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 18px;
        }

        .video-card {
            background: #ffffff;
            color: #111;
            border-radius: 12px;
            overflow: hidden;
            cursor: pointer;
            transition: transform .15s ease, box-shadow .15s ease;
        }

        .video-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, .12);
        }

        .thumbnail-wrapper {
            position: relative;
            padding-top: 56.25%;
            overflow: hidden;
            background-color: #ddd;
        }

        .thumbnail-wrapper img {
            position: absolute;
            top: 0; left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .duration-badge {
            position: absolute;
            right: 6px;
            bottom: 6px;
            background: rgba(0, 0, 0, .7);
            color: #fff;
            font-size: 11px;
            padding: 2px 6px;
            border-radius: 3px;
        }

        .video-info {
            padding: 10px 12px 14px;
            background: #fff;
            color: #111;
        }

        /* title + remove icon row */
        .video-info-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
            margin-bottom: 6px;
        }

        .video-title {
            font-size: 15px;
            font-weight: 600;
            line-height: 1.4;
        }

        .remove-save-form {
            margin: 0;
        }

        .remove-save-btn {
            border: none;
            background: transparent;
            padding: 4px;
            cursor: pointer;
            color: #606060;
        }

        .remove-save-btn i {
            font-size: 14px;
        }

        .remove-save-btn:hover {
            color: #111;
        }

        .video-meta {
            font-size: 13px;
            color: #555;
        }

        .video-meta span::after {
            content: "•";
            margin: 0 4px;
        }

        .video-meta span:last-child::after {
            content: "";
        }

        a.card-link {
            text-decoration: none;
            color: inherit;
            display: block;
        }

        @media (max-width: 768px) {
            .layout-wrapper {
                flex-direction: column;
            }

            .sidebar-wrapper {
                flex: 0 0 auto;
                height: auto;
            }
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="layout-wrapper">

    <!-- Sidebar -->
    <div class="sidebar-wrapper">
        <jsp:include page="sidebar.jsp">
            <jsp:param name="activeSection" value="saved-videos" />
        </jsp:include>
    </div>

    <!-- Main content (scrollable area) -->
    <div class="main-wrapper">
        <div class="page-wrapper">

            <h1>Library</h1>

            <div class="sub-title">
                <c:choose>
                    <c:when test="${empty videos}">
                        You don't have any saved videos yet.
                    </c:when>
                    <c:otherwise>
                        ${fn:length(videos)} video
                        <c:if test="${fn:length(videos) > 1}">s</c:if> saved
                    </c:otherwise>
                </c:choose>
            </div>

            <c:if test="${empty videos}">
                <div class="no-videos">
                    <i class="fa-regular fa-bookmark"></i>
                    <p>You have no saved videos.</p>
                </div>
            </c:if>

            <c:if test="${not empty videos}">
                <div class="video-grid">
                    <c:forEach var="v" items="${videos}">
                        <div class="video-card">
                            <a class="card-link"
                               href="${pageContext.request.contextPath}/watch?id=${v.id}">
                                <div class="thumbnail-wrapper">
                                    <img src="${pageContext.request.contextPath}/thumbnail?videoId=${v.id}"
                                         alt="${fn:escapeXml(v.title)}">

                                    <c:if test="${not empty v.durationSeconds}">
                                        <span class="duration-badge">
                                            ${v.durationLabel}
                                        </span>
                                    </c:if>
                                </div>
                            </a>

                            <div class="video-info">
                                <div class="video-info-header">
                                    <div class="video-title">${v.title}</div>

                                    <!-- remove / unsave button -->
                                    <form class="remove-save-form"
                                          method="post"
                                          action="${pageContext.request.contextPath}/user/save-video">
                                        <input type="hidden" name="videoId" value="${v.id}">
                                        <input type="hidden" name="returnUrl"
                                               value="${pageContext.request.contextPath}/saved-videos">
                                        <button type="submit"
                                                class="remove-save-btn"
                                                title="Remove from saved">
                                            <i class="fa-solid fa-xmark"></i>
                                        </button>
                                    </form>

                                </div>

                                <div class="video-meta">
                                    <span>${v.channelName}</span>
                                    <span>${v.view} views</span>
                                    <span>${v.timeAgo}</span>
                                </div>
                            </div>

                        </div>
                    </c:forEach>
                </div>
            </c:if>

        </div>
    </div>

</div>

</body>
</html>
