<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YouTube Clone - Home</title>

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

        /* Header */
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

        /* Layout */
        .main-container {
            display: flex;
            max-width: 1600px;
            margin: 0 auto;
        }

        /* Sidebar */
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

        /* Content */
        .content {
            flex: 1;
            padding: 24px;
        }

        .category-container {
            display: flex;
            overflow-x: auto;
            padding-bottom: 12px;
            margin-bottom: 24px;
            gap: 12px;
        }

        .category {
            padding: 6px 12px;
            background-color: #f2f2f2;
            border-radius: 16px;
            white-space: nowrap;
            cursor: pointer;
            font-size: 14px;
            text-decoration: none;
        }

        .category.active {
            background-color: #030303;
            color: #fff;
        }

        .videos-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }

        .video-card-link {
            text-decoration: none;
            color: inherit;
        }

        .video-card {
            cursor: pointer;
            transition: transform 0.15s ease;
        }

        .video-card:hover {
            transform: translateY(-2px);
        }

        .thumbnail {
            position: relative;
            width: 100%;
            padding-bottom: 56.25%; /* 16:9 */
            background-color: #e5e5e5;
            border-radius: 12px;
            overflow: hidden;
        }

        .thumbnail img {
            position: absolute;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .video-duration {
            position: absolute;
            bottom: 8px;
            right: 8px;
            background-color: rgba(0, 0, 0, 0.8);
            color: #fff;
            padding: 3px 4px;
            border-radius: 2px;
            font-size: 12px;
            font-weight: 500;
        }

        .video-info {
            display: flex;
            margin-top: 12px;
        }

        .channel-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background-color: #ccc;
            margin-right: 12px;
            overflow: hidden;
            flex-shrink: 0;
        }

        .channel-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 50%;
            display: block;
        }

        .video-details {
            flex: 1;
        }

        .video-title {
            font-weight: 700;
            margin-bottom: 4px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .channel-name {
            color: #606060;
            font-size: 14px;
            margin-bottom: 4px;
        }

        .video-meta {
            color: #606060;
            font-size: 14px;
        }

        /* "no videos after filter" message */
        .videos-no-results {
            margin-top: 16px;
            font-size: 14px;
            color: #606060;
            display: none;
        }

        /* MODALS: CHANNEL SWITCH + WELCOME BACK */
        .channel-modal-overlay {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.6);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 400;
        }

        .channel-modal {
            background: #fff;
            border-radius: 12px;
            width: 420px;
            max-height: 80vh;
            padding: 16px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.3);
            display: flex;
            flex-direction: column;
        }

        .channel-modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }

        .channel-modal-header span {
            font-size: 18px;
            font-weight: 500;
        }

        .channel-modal-close {
            border: none;
            background: transparent;
            font-size: 22px;
            cursor: pointer;
        }

        .channel-modal-body {
            overflow-y: auto;
            max-height: 60vh;
        }

        .channel-modal-item {
            display: flex;
            align-items: center;
            padding: 8px 4px;
            border-radius: 8px;
            cursor: pointer;
        }

        .channel-modal-item:hover {
            background: #f5f5f5;
        }

        .channel-modal-item.create {
            margin-top: 8px;
            border-top: 1px solid #e5e5e5;
            padding-top: 10px;
        }

        .channel-modal-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background-color: #ccc;
            margin-right: 10px;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
            text-transform: uppercase;
            font-weight: 500;
        }

        .channel-modal-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .channel-modal-info {
            display: flex;
            flex-direction: column;
        }

        .channel-modal-name {
            font-size: 14px;
            font-weight: 500;
        }

        .channel-modal-owner {
            font-size: 12px;
            color: #606060;
        }

        /* Responsive */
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

            .videos-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            }
        }

        @media (max-width: 480px) {
            .videos-grid {
                grid-template-columns: 1fr;
            }

            .search-container input {
                display: none;
            }

            .search-container button {
                background: none;
                border: none;
                padding: 0 10px;
            }
        }
    </style>
</head>
<body>

<!-- Header -->
<jsp:include page="header.jsp" />

<!-- Main Content -->
<div class="main-container">

    <!-- Sidebar (contains account-settings modal) -->
    <jsp:include page="sidebar.jsp" />

    <!-- Content Area -->
    <div class="content">
        <c:if test="${not empty msg}">
            <div style="margin-bottom: 16px; padding: 8px 12px; background:#e3f2fd; border-radius:4px;">
                ${msg}
            </div>
        </c:if>

        <!-- Categories -->
        <div class="category-container">
            <a class="category ${selectedCategoryId == 0 ? 'active' : ''}"
               href="${pageContext.request.contextPath}/user">
                All
            </a>

            <c:forEach var="cat" items="${categories}">
                <a class="category ${selectedCategoryId == cat.id ? 'active' : ''}"
                   href="${pageContext.request.contextPath}/user?categoryId=${cat.id}">
                    ${cat.name}
                </a>
            </c:forEach>
        </div>

        <!-- Videos Grid -->
        <div class="videos-grid" id="videosGrid">
            <c:if test="${empty videos}">
                <p>No videos available.</p>
            </c:if>

            <c:forEach var="v" items="${videos}">
                <c:set var="safeLikeCount" value="${empty v.likeCount ? 0 : v.likeCount}" />
                <a class="video-card-link"
                   href="${pageContext.request.contextPath}/watch?id=${v.id}">
                    <div class="video-card">
                        <div class="thumbnail">
                            <img src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                 alt="${v.title}">
                            <div class="video-duration" data-duration="${v.durationSeconds}">0:00</div>
                        </div>
                        <div class="video-info">
                            <div class="channel-avatar">
                                <img src="${pageContext.request.contextPath}/channel/profile?id=${v.channelId}"
                                     alt="${v.channelName}"
                                     onerror="this.style.display='none'; this.parentElement.style.backgroundColor='#ff0000';">
                            </div>
                            <div class="video-details">
                                <div class="video-title">${v.title}</div>
                                <div class="channel-name">${v.channelName}</div>
                                <div class="video-meta">
                                    <!-- views + likes wrapped for JS formatting -->
                                    <span class="video-views"
                                          data-views="${v.view}">${v.view}</span> views
                                    • ${v.timeAgo}
                                    • <span class="video-likes"
                                             data-likes="${safeLikeCount}">
                                        <c:out value="${safeLikeCount}" />
                                      </span> likes
                                </div>
                            </div>
                        </div>
                    </div>
                </a>
            </c:forEach>
        </div>

        <!-- shown when JS filter has no matches -->
        <div id="videosNoResults" class="videos-no-results">
            No videos match your search.
        </div>
    </div>
</div>

<!-- CHANNEL SWITCH MODAL -->
<div class="channel-modal-overlay" id="channelModal">
    <div class="channel-modal">
        <div class="channel-modal-header">
            <span>Switch account</span>
            <button type="button" class="channel-modal-close" onclick="closeChannelModal()">&times;</button>
        </div>
        <div class="channel-modal-body">
            <c:if test="${empty myChannels}">
                <p style="font-size:14px;color:#606060;">
                    You don't have any channels yet.
                </p>
            </c:if>

            <c:forEach var="ch" items="${myChannels}">
                <div class="channel-modal-item"
                     onclick="switchChannel(${ch.id})">
                    <div class="channel-modal-avatar">
                        <img src="${pageContext.request.contextPath}/channel/profile?id=${ch.id}"
                             alt="${ch.name}"
                             onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(ch.name,0,1)}';">
                    </div>
                    <div class="channel-modal-info">
                        <div class="channel-modal-name">${ch.name}</div>
                        <div class="channel-modal-owner">Your channel</div>
                    </div>
                </div>
            </c:forEach>

            <div class="channel-modal-item create"
                 onclick="location.href='${pageContext.request.contextPath}/user/channel?action=new'">
                <i class="fas fa-plus-circle" style="margin-right:10px;"></i>
                <span>Create a channel</span>
            </div>
        </div>
    </div>
</div>

<!-- WELCOME BACK MODAL -->
<div class="channel-modal-overlay" id="welcomeBackModal" style="display:none;">
    <div class="channel-modal">
        <div class="channel-modal-header">
            <span>Welcome back</span>
            <button type="button" class="channel-modal-close"
                    onclick="closeWelcomeBackModal()">&times;</button>
        </div>
        <div class="channel-modal-body">
            <c:if test="${not empty welcomeBackName}">
                <p style="font-size:15px;margin-bottom:8px;">
                    Welcome back, <strong>${welcomeBackName}</strong>! 👋
                </p>
                <p style="font-size:13px;color:#606060;">
                    Your account has been reactivated. Enjoy watching videos again.
                </p>
            </c:if>
        </div>
    </div>
</div>

<script>
    /* ======= GLOBAL MODAL FUNCTIONS ======= */
    function openChannelModal() {
        const m = document.getElementById('channelModal');
        if (m) m.style.display = 'flex';
    }

    function closeChannelModal() {
        const m = document.getElementById('channelModal');
        if (m) m.style.display = 'none';
    }

    function openWelcomeBackModal() {
        const m = document.getElementById('welcomeBackModal');
        if (m) m.style.display = 'flex';
    }

    function closeWelcomeBackModal() {
        const m = document.getElementById('welcomeBackModal');
        if (m) m.style.display = 'none';
    }

    function switchChannel(channelId) {
        window.location.href =
            '${pageContext.request.contextPath}/switch-channel?id=' + channelId;
    }

    // --------- NEW: Compact number formatting for subs, likes, views ---------
    function formatCompactNumber(num) {
        const n = Number(num);
        if (isNaN(n) || !isFinite(n) || n <= 0) return '0';
        if (n >= 1000000) {
            return (n / 1000000).toFixed(1).replace(/\.0$/, '') + 'M';
        }
        if (n >= 1000) {
            return (n / 1000).toFixed(1).replace(/\.0$/, '') + 'K';
        }
        return n.toString();
    }

    document.addEventListener('DOMContentLoaded', function() {
        // Close modals when clicking on overlay
        const overlay = document.getElementById('channelModal');
        if (overlay) {
            overlay.addEventListener('click', function(e) {
                if (e.target === overlay) {
                    closeChannelModal();
                }
            });
        }

        const welcomeOverlay = document.getElementById('welcomeBackModal');
        if (welcomeOverlay) {
            welcomeOverlay.addEventListener('click', function(e) {
                if (e.target === welcomeOverlay) {
                    closeWelcomeBackModal();
                }
            });
        }

        const categories = document.querySelectorAll('.category');
        categories.forEach(category => {
            category.addEventListener('click', function() {
                categories.forEach(c => c.classList.remove('active'));
                this.classList.add('active');
            });
        });

        const sidebarItems = document.querySelectorAll('.sidebar-item');
        sidebarItems.forEach(item => {
            item.addEventListener('click', function() {
                sidebarItems.forEach(i => i.classList.remove('active'));
                this.classList.add('active');
            });
        });

        /* ========= GLOBAL SEARCH: video title + channel name ========= */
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
                const channelEl = card.querySelector('.channel-name');

                const titleText   = titleEl   ? titleEl.textContent.toLowerCase()   : '';
                const channelText = channelEl ? channelEl.textContent.toLowerCase() : '';

                const combined = titleText + ' ' + channelText;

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
        /* ================== END GLOBAL SEARCH ================== */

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

        // Notification dropdown toggle + mark read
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

        function formatDuration(seconds) {
            if (!seconds || seconds < 0) return '0:00';

            const hours = Math.floor(seconds / 3600);
            const minutes = Math.floor((seconds % 3600) / 60);
            const secs = Math.floor(seconds % 60);

            if (hours > 0) {
                return hours + ':' +
                    minutes.toString().padStart(2, '0') + ':' +
                    secs.toString().padStart(2, '0');
            } else {
                return minutes + ':' + secs.toString().padStart(2, '0');
            }
        }

        const durationElements = document.querySelectorAll('.video-duration');
        durationElements.forEach(element => {
            const seconds = parseInt(element.getAttribute('data-duration'));
            if (seconds && seconds > 0) {
                element.textContent = formatDuration(seconds);
            } else {
                element.textContent = '0:00';
            }
        });

        // --------- APPLY compact formatting to views + likes ---------
        const viewElements = document.querySelectorAll('.video-views');
        viewElements.forEach(el => {
            const raw = el.getAttribute('data-views') || el.textContent;
            el.textContent = formatCompactNumber(raw);
        });

        const likeElements = document.querySelectorAll('.video-likes');
        likeElements.forEach(el => {
            const raw = el.getAttribute('data-likes') || el.textContent;
            el.textContent = formatCompactNumber(raw);
        });
    });

    // Auto-open welcome-back modal if attribute is present
    <%-- This JS is only rendered if welcomeBackName exists --%>
    <c:if test="${not empty welcomeBackName}">
    document.addEventListener('DOMContentLoaded', function() {
        openWelcomeBackModal();
    });
    </c:if>
</script>

</body>
</html>
