<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${channel.name}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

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
        }

        /* Header (same as user-dashboard.jsp) */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 16px;
            height: 56px;
            background-color: #fff;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
        }

        .logo-container {
            display: flex;
            align-items: center;
        }

        .logo {
            display: flex;
            align-items: center;
            color: #ff0000;
            font-size: 20px;
            font-weight: bold;
        }

        .logo i {
            margin-right: 5px;
        }

        .search-container {
            display: flex;
            align-items: center;
            flex: 0 1 728px;
            margin: 0 40px;
        }

        .search-container input {
            height: 40px;
            padding: 0 12px;
            border: 1px solid #ccc;
            border-radius: 2px 0 0 2px;
            flex: 1;
            font-size: 16px;
        }

        .search-container button {
            height: 40px;
            padding: 0 20px;
            border: 1px solid #ccc;
            border-left: none;
            background-color: #f8f8f8;
            border-radius: 0 2px 2px 0;
            cursor: pointer;
        }

        .user-actions {
            display: flex;
            align-items: center;
        }

        .user-actions i {
            margin-left: 24px;
            font-size: 18px;
            cursor: pointer;
        }

        .upload-icon {
            color: inherit;
            text-decoration: none;
        }

        /* Notification bell + badge + dropdown */
        .notification-wrapper {
            position: relative;
            display: inline-block;
            margin-left: 24px;
        }

        .notification-bell {
            position: relative;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }

        .notification-bell i {
            font-size: 18px;
        }

        .badge {
            position: absolute;
            top: -6px;
            right: -10px;
            min-width: 18px;
            padding: 2px 4px;
            border-radius: 999px;
            background: #e60000;
            color: #fff;
            font-size: 10px;
            line-height: 1;
            text-align: center;
            font-weight: bold;
        }

        .notification-dropdown {
            position: absolute;
            right: -20px;
            top: 40px;
            width: 420px;
            max-height: 600px;
            overflow-y: auto;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.25);
            padding: 8px 0;
            display: none;
            z-index: 300;
        }

        .notification-dropdown.show {
            display: block;
        }

        .notification-header {
            padding: 8px 16px;
            font-size: 16px;
            font-weight: 500;
            border-bottom: 1px solid #e5e5e5;
        }

        .notification-item {
            display: flex;
            padding: 8px 16px;
            cursor: pointer;
            text-decoration: none;
            color: inherit;
        }

        .notification-item:hover {
            background-color: #f5f5f5;
        }

        .notification-item.unread {
            background-color: #eef3ff;
        }

        .notification-thumb {
            width: 120px;
            height: 68px;
            border-radius: 8px;
            overflow: hidden;
            background: #ddd;
            margin-right: 12px;
            flex-shrink: 0;
        }

        .notification-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .notification-info {
            flex: 1;
        }

        .notification-title {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 4px;
        }

        .notification-meta {
            font-size: 12px;
            color: #666;
        }

        .notification-empty {
            padding: 12px 16px;
            font-size: 14px;
            color: #666;
        }

        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background-color: #ff0000;
            margin-left: 24px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 14px;
            text-transform: uppercase;
            font-weight: 500;
            overflow: hidden;
        }

        .user-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 50%;
            display: block;
        }

        /* User dropdown */
        .user-menu {
            position: relative;
        }

        .user-dropdown {
            position: absolute;
            right: 0;
            top: 44px;
            width: 280px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
            padding: 12px;
            display: none;
            z-index: 200;
        }

        .user-dropdown.show {
            display: block;
        }

        .user-dropdown-header {
            display: flex;
            align-items: center;
            padding-bottom: 10px;
            border-bottom: 1px solid #e5e5e5;
            margin-bottom: 10px;
        }

        .user-dropdown-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #ff0000;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 500;
            margin-right: 10px;
            text-transform: uppercase;
            overflow: hidden;
        }

        .user-dropdown-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 50%;
        }

        .user-dropdown-name {
            font-weight: 500;
        }

        .user-dropdown-email {
            font-size: 13px;
            color: #606060;
        }

        .user-dropdown-footer a {
            display: inline-block;
            font-size: 14px;
            color: #065fd4;
            text-decoration: none;
            margin-top: 6px;
        }

        .user-dropdown-footer a:hover {
            text-decoration: underline;
        }

        /* Layout wrapper */
        .main-container {
            display: flex;
            max-width: 1600px;
            margin: 0 auto;
        }

        /* Sidebar (same style as user-dashboard.jsp) */
        .sidebar {
            width: 240px;
            background-color: #fff;
            padding: 12px 0;
            height: calc(100vh - 56px);
            position: sticky;
            top: 56px;
            overflow-y: auto;
            border-right: 1px solid #e5e5e5;
        }

        .sidebar-item {
            display: flex;
            align-items: center;
            padding: 10px 24px;
            cursor: pointer;
        }

        .sidebar-item.active {
            background-color: #f2f2f2;
        }

        .sidebar-item:hover {
            background-color: #f5f5f5;
        }

        .sidebar-item i {
            margin-right: 24px;
            font-size: 18px;
        }

        .sidebar-divider {
            height: 1px;
            background-color: #e5e5e5;
            margin: 12px 0;
        }

        .sidebar-title {
            padding: 8px 24px;
            font-size: 14px;
            color: #606060;
            text-transform: uppercase;
        }

        .sidebar-sub-channel {
            display: flex;
            align-items: center;
            padding: 8px 24px;
            cursor: pointer;
        }

        .sidebar-sub-channel:hover {
            background-color: #f5f5f5;
        }

        .sidebar-sub-avatar {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            margin-right: 12px;
            background-color: #ccc;
            overflow: hidden;
        }

        .sidebar-sub-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .sidebar-sub-name {
            font-size: 14px;
            color: #030303;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        /* Content on the right side */
        .content {
            flex: 1;
            padding: 24px;
        }

        /* "no videos after filter" message (reuse from dashboard) */
        .videos-no-results {
            margin-top: 16px;
            font-size: 14px;
            color: #606060;
            display: none;
        }

        /* Responsive (same as user-dashboard.jsp) */
        @media (max-width: 1200px) {
            .sidebar {
                width: 72px;
            }

            .sidebar-item span {
                display: none;
            }

            .sidebar-title, .sidebar-divider,
            .sidebar-sub-channel, .sidebar-sub-name {
                display: none;
            }

            .sidebar-item {
                justify-content: center;
                padding: 16px 0;
            }

            .sidebar-item i {
                margin-right: 0;
            }
        }

        @media (max-width: 768px) {
            .search-container {
                margin: 0 10px;
            }

            .user-actions i:not(.fa-video) {
                display: none;
            }
        }

        @media (max-width: 480px) {
            .search-container input {
                display: none;
            }

            .search-container button {
                background: none;
                border: none;
                padding: 0 10px;
            }
        }

        /* ===== CHANNEL PAGE SPECIFIC STYLES ===== */

        .channel-page {
            max-width: 1300px;
            margin: 0 auto;
            background-color: #fff;
            border-radius: 0 0 16px 16px;
            overflow: hidden;
        }

        .channel-banner {
            height: 180px;
            background: linear-gradient(90deg, #ff9f43, #ff6b6b, #6c5ce7);
        }

        .channel-header {
            display: flex;
            padding: 16px 24px 8px 24px;
            align-items: flex-end;
            gap: 16px;
            background-color: #fff;
        }

        .channel-avatar-lg {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            margin-top: -50px;
            border: 4px solid #fff;
            background-color: #ff0000;
            overflow: hidden;
            flex-shrink: 0;
        }

        .channel-avatar-lg img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .channel-main {
            flex: 1;
        }

        .channel-title-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
        }

        .channel-name {
            font-size: 26px;
            font-weight: 600;
        }

        .channel-handle {
            font-size: 14px;
            color: #606060;
            margin-top: 4px;
        }

        .channel-meta {
            font-size: 14px;
            color: #606060;
            margin-top: 4px;
        }

        .channel-description {
            font-size: 14px;
            color: #303030;
            margin-top: 8px;
            max-width: 600px;
        }

        .subscribe-btn {
            padding: 10px 22px;
            border-radius: 20px;
            border: none;
            background-color: #000;
            color: #fff;
            font-weight: 500;
            cursor: pointer;
        }

        .subscribe-btn.subscribed {
            background-color: #e5e5e5;
            color: #000;
        }

        .subscribe-btn[disabled] {
            cursor: default;
            opacity: 0.7;
        }

        .channel-tabs {
            margin-top: 16px;
            border-bottom: 1px solid #e5e5e5;
            padding: 0 24px;
            background-color: #fff;
        }

        .tab-row {
            display: flex;
            gap: 24px;
        }

        .tab {
            padding: 10px 0;
            font-size: 14px;
            cursor: pointer;
            position: relative;
        }

        .tab.active::after {
            content: "";
            position: absolute;
            left: 0;
            right: 0;
            bottom: -1px;
            height: 2px;
            background-color: #000;
        }

        .channel-content {
            padding: 16px 24px 32px 24px;
            background-color: #fff;
        }

        .channel-page .videos-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 16px;
        }

        .video-card-link {
            text-decoration: none;
            color: inherit;
        }

        .video-card {
            cursor: pointer;
        }

        .thumbnail {
            position: relative;
            width: 100%;
            padding-bottom: 56.25%;
            border-radius: 12px;
            overflow: hidden;
            background-color: #ddd;
        }

        .thumbnail img {
            position: absolute;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .video-duration {
            position: absolute;
            bottom: 6px;
            right: 6px;
            background-color: rgba(0,0,0,0.8);
            color: #fff;
            padding: 2px 4px;
            font-size: 11px;
            border-radius: 3px;
        }

        .video-info {
            margin-top: 8px;
        }

        .video-title {
            font-weight: 500;
            font-size: 14px;
            margin-bottom: 3px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .video-meta {
            font-size: 12px;
            color: #606060;
        }

        @media (max-width: 768px) {
            .channel-header {
                flex-direction: column;
                align-items: flex-start;
            }
            .channel-title-row {
                flex-direction: column;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>

<!-- HEADER -->
<jsp:include page="header.jsp" />

<div class="main-container">

    <!-- SIDEBAR -->
    <jsp:include page="sidebar.jsp" />

    <!-- RIGHT CONTENT -->
    <div class="content">

        <div class="channel-page">

            <div class="channel-banner"></div>

            <div class="channel-header">
                <div class="channel-avatar-lg">
                    <img src="${pageContext.request.contextPath}/channel/profile?id=${channel.id}"
                         alt="${channel.name}"
                         onerror="this.style.display='none';">
                </div>

                <div class="channel-main">
                    <div class="channel-title-row">
                        <div>
                            <div class="channel-name">${channel.name}</div>
                            <div class="channel-handle">
                                @${fn:toLowerCase(fn:replace(channel.name, ' ', ''))}
                            </div>
                            <div class="channel-meta">
                                <c:choose>
                                    <c:when test="${subCount gt 0}">
                                        ${subCount} subscribers
                                    </c:when>
                                    <c:otherwise>0 subscribers</c:otherwise>
                                </c:choose>
                                •
                                <c:choose>
                                    <c:when test="${not empty videos}">
                                        ${fn:length(videos)} videos
                                    </c:when>
                                    <c:otherwise>0 videos</c:otherwise>
                                </c:choose>
                            </div>
                            <div class="channel-description">
                                <c:out value="${channel.description}" />
                            </div>
                        </div>

                        <div>
                            <c:choose>
                                <%-- Owner: cannot subscribe --%>
                                <c:when test="${isOwner}">
                                    <button class="subscribe-btn subscribed" disabled>
                                        Your channel
                                    </button>
                                </c:when>

                                <%-- Not logged in: send to login --%>
                                <c:when test="${empty loginuser}">
                                    <button class="subscribe-btn"
                                            onclick="location.href='${pageContext.request.contextPath}/login'">
                                        Subscribe
                                    </button>
                                </c:when>

                                <%-- Normal user: subscribe/unsubscribe --%>
                                <c:otherwise>
                                    <form action="${pageContext.request.contextPath}/user/subscriptions"
                                          method="get"
                                          style="display:inline;">
                                        <input type="hidden" name="channelId" value="${channel.id}">
                                        <input type="hidden" name="returnUrl"
                                               value="${pageContext.request.contextPath}/channel?id=${channel.id}">
                                        <c:choose>
                                            <c:when test="${subscribed}">
                                                <input type="hidden" name="action" value="delete">
                                                <button type="submit"
                                                        class="subscribe-btn subscribed">
                                                    Subscribed
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <input type="hidden" name="action" value="add">
                                                <button type="submit"
                                                        class="subscribe-btn">
                                                    Subscribe
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </div>

            <div class="channel-tabs">
                <div class="tab-row">
                    <div class="tab active">Videos</div>
                </div>
            </div>

            <div class="channel-content">
                <c:if test="${not empty msg}">
                    <div style="margin-bottom:12px;padding:8px 10px;background:#e3f2fd;border-radius:4px;">
                        ${msg}
                    </div>
                </c:if>

                <c:if test="${empty videos}">
                    <p>This channel has no videos yet.</p>
                </c:if>

                <c:if test="${not empty videos}">
                    <div class="videos-grid" id="videosGrid">
                        <c:forEach var="v" items="${videos}">
                            <a class="video-card-link"
                               href="${pageContext.request.contextPath}/watch?id=${v.id}">
                                <div class="video-card">
                                    <div class="thumbnail">
                                        <img src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                             alt="${v.title}">
                                        <div class="video-duration"
                                             data-duration="${v.durationSeconds}">
                                            <c:if test="${empty v.durationSeconds}">0:00</c:if>
                                        </div>
                                    </div>
                                    <div class="video-info">
                                        <div class="video-title">${v.title}</div>
                                        <div class="video-meta">
                                            ${v.view} views •
                                            <c:choose>
                                                <c:when test="${not empty v.timeAgo}">
                                                    ${v.timeAgo}
                                                </c:when>
                                                <c:otherwise>${v.createdAt}</c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>
                            </a>
                        </c:forEach>
                    </div>

                    <!-- Optional: message when search filter hides all videos -->
                    <div id="videosNoResults" class="videos-no-results">
                        No videos match your search.
                    </div>
                </c:if>
            </div>
        </div>

    </div> <!-- /.content -->
</div> <!-- /.main-container -->

<script>
    document.addEventListener('DOMContentLoaded', function () {
        // ========== DURATION FORMAT ==========
        function formatDuration(seconds) {
            if (!seconds || seconds < 0) return '0:00';
            const h = Math.floor(seconds / 3600);
            const m = Math.floor((seconds % 3600) / 60);
            const s = Math.floor(seconds % 60);
            if (h > 0) {
                return h + ':' +
                    m.toString().padStart(2, '0') + ':' +
                    s.toString().padStart(2, '0');
            } else {
                return m + ':' + s.toString().padStart(2, '0');
            }
        }

        document.querySelectorAll('.video-duration').forEach(function (el) {
            const sec = parseInt(el.getAttribute('data-duration'));
            if (sec && sec > 0) el.textContent = formatDuration(sec);
            else el.textContent = '0:00';
        });

        // ========== SIMPLE GLOBAL SEARCH (same behavior as dashboard) ==========
        const videosGrid      = document.getElementById('videosGrid');
        const videoCards      = videosGrid ? videosGrid.querySelectorAll('.video-card-link') : [];
        const videosNoResults = document.getElementById('videosNoResults');

        const globalSearchInput  = document.getElementById('globalSearchInput') ||
                                   document.querySelector('.search-container input');
        const globalSearchButton = document.getElementById('globalSearchButton') ||
                                   document.querySelector('.search-container button');

        function filterVideosByQuery(query) {
            if (!videoCards || videoCards.length === 0) return;

            const q = (query || '').toLowerCase().trim();
            let visibleCount = 0;

            videoCards.forEach(function(card) {
                const titleEl   = card.querySelector('.video-title');

                const titleText   = titleEl ? titleEl.textContent.toLowerCase() : '';
                const combined    = titleText;

                if (q === '' || combined.indexOf(q) !== -1) {
                    card.style.display = '';
                    visibleCount++;
                } else {
                    card.style.display = 'none';
                }
            });

            if (videosNoResults) {
                if (q !== '' && visibleCount === 0) {
                    videosNoResults.style.display = 'block';
                } else {
                    videosNoResults.style.display = 'none';
                }
            }
        }

        if (globalSearchInput) {
            globalSearchInput.addEventListener('input', function() {
                filterVideosByQuery(this.value);
            });

            globalSearchInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    filterVideosByQuery(this.value);
                }
            });
        }

        if (globalSearchButton && globalSearchInput) {
            globalSearchButton.addEventListener('click', function(e) {
                e.preventDefault();
                filterVideosByQuery(globalSearchInput.value);
            });
        }

        // ========== USER DROPDOWN ==========
        const userMenu = document.querySelector('.user-menu');
        const userAvatar = document.getElementById('userAvatar');
        const userDropdown = document.getElementById('userDropdown');

        if (userAvatar && userDropdown) {
            userAvatar.addEventListener('click', function(e) {
                e.stopPropagation();
                userDropdown.classList.toggle('show');
            });

            document.addEventListener('click', function(e) {
                if (userMenu && !userMenu.contains(e.target)) {
                    userDropdown.classList.remove('show');
                }
            });
        }

        // ========== NOTIFICATION DROPDOWN ==========
        const notifWrapper  = document.getElementById('notificationWrapper');
        const notifBell     = document.getElementById('notificationBell');
        const notifDropdown = document.getElementById('notificationDropdown');
        const contextPath   = '${pageContext.request.contextPath}';
        let notificationsMarked = false;

        if (notifBell && notifDropdown) {
            notifBell.addEventListener('click', function(e) {
                e.stopPropagation();
                const willShow = !notifDropdown.classList.contains('show');
                notifDropdown.classList.toggle('show');

                if (willShow && !notificationsMarked) {
                    fetch(contextPath + '/notifications/mark-read', {
                        method: 'POST'
                    }).then(function() {
                        notificationsMarked = true;
                        const badge = notifWrapper.querySelector('.badge');
                        if (badge) {
                            badge.style.display = 'none';
                        }
                    }).catch(function(err) {
                        console.log('mark-read error', err);
                    });
                }
            });

            document.addEventListener('click', function(e) {
                if (notifWrapper && !notifWrapper.contains(e.target)) {
                    notifDropdown.classList.remove('show');
                }
            });
        }
    });
</script>

</body>
</html>
