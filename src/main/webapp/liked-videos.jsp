<%@ page contentType="text/html;charset=UTF-8" language="java" %> 
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Liked videos</title>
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

        /* ===== Sidebar styles (shared) ===== */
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
        }

        .sidebar-item i {
            width: 22px;
            margin-right: 16px;
            text-align: center;
            font-size: 18px;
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

        .sidebar-item:hover,
        .sidebar-sub-channel:hover {
            cursor: pointer;
        }

        /* ===== Liked videos layout (inside main area) ===== */
        .playlist-container {
            max-width: 1400px;
            margin: 24px auto;
            padding: 0 24px 32px;
            display: grid;
            grid-template-columns: minmax(0, 1.2fr) minmax(0, 2fr);
            gap: 24px;
            align-items: flex-start;
        }

        .playlist-card {
            background-color: #211d19;
            color: #fff;
            border-radius: 16px;
            padding: 16px;
            display: flex;
            flex-direction: column;
        }

        .playlist-thumb {
            width: 100%;
            border-radius: 12px;
            overflow: hidden;
            background-color: #444;
            margin-bottom: 16px;
        }

        .playlist-thumb img {
            width: 100%;
            height: auto;
            display: block;
            object-fit: cover;
        }

        .playlist-info h1 {
            font-size: 24px;
            margin-bottom: 8px;
        }

        .playlist-meta {
            font-size: 14px;
            color: #e0e0e0;
            margin-bottom: 16px;
        }

        .playlist-actions-row {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .round-btn {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            border: none;
            background-color: #3b332c;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            color: #fff;
        }

        .primary-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 18px;
            border-radius: 999px;
            border: none;
            background-color: #fff;
            color: #000;
            font-weight: 500;
            cursor: pointer;
            gap: 8px;
        }

        .outline-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 10px 18px;
            border-radius: 999px;
            border: 1px solid #3b332c;
            background-color: transparent;
            color: #fff;
            font-weight: 500;
            cursor: pointer;
            gap: 8px;
        }

        /* Right side list */
        .list-header {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 12px;
        }

        .chip {
            padding: 6px 12px;
            border-radius: 16px;
            font-size: 13px;
            background-color: #f2f2f2;
            cursor: pointer;
        }

        .chip.active {
            background-color: #000;
            color: #fff;
        }

        .liked-list {
            background-color: #fff;
            border-radius: 12px;
            padding: 8px 0;
        }

        /* row: index | (thumb + info) | close button */
        .liked-row {
            display: grid;
            grid-template-columns: auto minmax(0, 1fr) auto;
            gap: 12px;
            padding: 8px 16px;
            align-items: center;
        }

        .liked-row:hover {
            background-color: #f9f9f9;
        }

        .liked-index {
            font-size: 14px;
            color: #606060;
        }

        /* link containing thumb + info */
        .liked-link {
            display: grid;
            grid-template-columns: 168px minmax(0, 1fr);
            gap: 12px;
            text-decoration: none;
            color: inherit;
            align-items: center;
        }

        .liked-thumb {
            position: relative;
            width: 168px;
            height: 94px;
            border-radius: 10px;
            overflow: hidden;
            background-color: #ddd;
        }

        .liked-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .liked-duration {
            position: absolute;
            bottom: 4px;
            right: 4px;
            background-color: rgba(0,0,0,0.8);
            color: #fff;
            padding: 2px 4px;
            font-size: 11px;
            border-radius: 3px;
        }

        .liked-info-title {
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 4px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .liked-info-channel,
        .liked-info-meta {
            font-size: 12px;
            color: #606060;
        }

        /* remove button */
        .liked-remove-form {
            margin-left: 8px;
        }

        .liked-remove-btn {
            border: none;
            background: transparent;
            cursor: pointer;
            color: #606060;
            padding: 4px;
        }

        .liked-remove-btn:hover {
            color: #000;
        }

        @media (max-width: 1000px) {
            .playlist-container {
                grid-template-columns: 1fr;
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
                <jsp:param name="activeSection" value="liked-videos" />
            </jsp:include>
        </div>

        <!-- Main content (scrollable area) -->
        <div class="main-wrapper">
            <div class="playlist-container">

                <!-- LEFT: big playlist card -->
                <div class="playlist-card">
                    <div>
                        <div class="playlist-thumb">
                            <c:choose>
                                <c:when test="${not empty likedVideos}">
                                    <!-- first liked video's thumbnail -->
                                    <c:forEach var="v" items="${likedVideos}" varStatus="st">
                                        <c:if test="${st.first}">
                                            <img src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                                 alt="${v.title}">
                                        </c:if>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <!-- blank placeholder -->
                                    <div style="width:100%;height:100%;background:#555;"></div>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="playlist-info">
                            <h1>Liked videos</h1>
                            <div class="playlist-meta">
                                <c:choose>
                                    <c:when test="${not empty likedVideos}">
                                        ${fn:length(likedVideos)} videos
                                    </c:when>
                                    <c:otherwise>
                                        No videos
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>

                    <div class="playlist-actions-row">
                        <button class="round-btn" title="Download">
                            <i class="fa-solid fa-arrow-down"></i>
                        </button>
                        <button class="round-btn" title="More">
                            <i class="fa-solid fa-ellipsis-vertical"></i>
                        </button>
                        <!-- Play all -->
                        <button class="primary-btn" id="playAllBtn">
                            <i class="fa-solid fa-play"></i>
                            Play all
                        </button>
                        <!-- Shuffle -->
                        <button class="outline-btn" id="shuffleBtn">
                            <i class="fa-solid fa-shuffle"></i>
                            Shuffle
                        </button>
                    </div>
                </div>

                <!-- RIGHT: list of liked videos -->
                <div>
                    <div class="list-header">
                        <div class="chip active">All</div>
                        <div class="chip">Videos</div>
                        <div class="chip">Shorts</div>
                    </div>

                    <div class="liked-list">
                        <c:if test="${empty likedVideos}">
                            <div style="padding:16px;font-size:14px;color:#606060;">
                                You don't have any liked videos yet.
                            </div>
                        </c:if>

                        <c:forEach var="v" items="${likedVideos}" varStatus="st">
                            <div class="liked-row">
                                <div class="liked-index">${st.index + 1}</div>

                                <!-- clickable video area -->
                                <a href="${pageContext.request.contextPath}/watch?id=${v.id}"
                                   class="liked-link">
                                    <div class="liked-thumb">
                                        <img src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                             alt="${v.title}">
                                        <div class="liked-duration" data-duration="${v.durationSeconds}">
                                            <c:if test="${empty v.durationSeconds}">0:00</c:if>
                                        </div>
                                    </div>
                                    <div>
                                        <div class="liked-info-title">${v.title}</div>
                                        <div class="liked-info-channel">
                                            <c:choose>
                                                <c:when test="${not empty v.channelName}">
                                                    ${v.channelName}
                                                </c:when>
                                                <c:otherwise>
                                                    Channel ID: ${v.channelId}
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="liked-info-meta">
                                            ${v.view} views
                                            <c:if test="${not empty v.timeAgo}">
                                                • ${v.timeAgo}
                                            </c:if>
                                        </div>
                                    </div>
                                </a>

                                <!-- remove like button -->
                                <form class="liked-remove-form"
                                      method="post"
                                      action="${pageContext.request.contextPath}/liked-videos">
                                    <input type="hidden" name="action" value="unlike">
                                    <input type="hidden" name="videoId" value="${v.id}">
                                    <button type="submit"
                                            class="liked-remove-btn"
                                            title="Remove from liked videos">
                                        <i class="fa-solid fa-xmark"></i>
                                    </button>
                                </form>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- JS: duration formatting + Play all / Shuffle with saved shuffle order -->
    <script>
        // Build JS array of liked video IDs from JSP
        const likedVideoIds = [
            <c:forEach var="v" items="${likedVideos}" varStatus="st">
                ${st.first ? "" : ","}${v.id}
            </c:forEach>
        ];
        const contextPath = '${pageContext.request.contextPath}';
        const SHUFFLE_KEY = 'liked_shuffled_playlist';

        document.addEventListener('DOMContentLoaded', function () {
            // ---------- duration formatting ----------
            function formatDuration(seconds) {
                if (!seconds || isNaN(seconds) || seconds < 0) return '0:00';
                seconds = Math.floor(seconds);
                const h = Math.floor(seconds / 3600);
                const m = Math.floor((seconds % 3600) / 60);
                const s = seconds % 60;

                if (h > 0) {
                    return (
                        h + ':' +
                        String(m).padStart(2,'0') + ':' +
                        String(s).padStart(2,'0')
                    );
                } else {
                    return (
                        m + ':' +
                        String(s).padStart(2,'0')
                    );
                }
            }

            document.querySelectorAll('.liked-duration').forEach(function (el) {
                const raw = el.getAttribute('data-duration');
                const sec = parseInt(raw, 10);
                if (!isNaN(sec) && sec > 0) {
                    el.textContent = formatDuration(sec);
                } else {
                    el.textContent = '0:00';
                }
            });

            // ---------- helpers ----------
            function goToPlaylist(ids) {
                if (!ids || ids.length === 0) return;
                const firstId = ids[0];
                const playlistParam = encodeURIComponent(ids.join(','));
                const url = contextPath + '/watch?id=' + firstId + '&playlist=' + playlistParam;
                window.location.href = url;
            }

            function saveShuffledPlaylist(ids) {
                try {
                    localStorage.setItem(SHUFFLE_KEY, JSON.stringify(ids));
                } catch (e) {}
            }

            function loadShuffledPlaylist() {
                try {
                    const raw = localStorage.getItem(SHUFFLE_KEY);
                    if (!raw) return null;
                    const parsed = JSON.parse(raw);
                    return parsed.filter(id => likedVideoIds.includes(id));
                } catch (e) {
                    return null;
                }
            }

            // ---------- PLAY ALL ----------
            const playAllBtn = document.getElementById('playAllBtn');
            if (playAllBtn) {
                playAllBtn.addEventListener('click', function () {
                    if (!likedVideoIds || likedVideoIds.length === 0) return;
                    const saved = loadShuffledPlaylist();
                    const idsToPlay = (saved && saved.length > 0) ? saved : likedVideoIds;
                    goToPlaylist(idsToPlay);
                });
            }

            // ---------- SHUFFLE ----------
            const shuffleBtn = document.getElementById('shuffleBtn');
            if (shuffleBtn) {
                shuffleBtn.addEventListener('click', function () {
                    if (!likedVideoIds || likedVideoIds.length === 0) return;
                    const shuffled = likedVideoIds.slice().sort(() => Math.random() - 0.5);
                    saveShuffledPlaylist(shuffled);
                    goToPlaylist(shuffled);
                });
            }
        });
    </script>

</body>
</html>
