<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${video.title}</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Keep font-awesome because this page uses icons -->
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

        /* ---------- HEADER ---------- */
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
            cursor: pointer;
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
            gap: 12px;
        }

        .user-actions i {
            font-size: 18px;
            cursor: pointer;
        }

        .user-actions a {
            color: inherit;
        }

        .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background-color: #ff0000;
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

        /* Channel switcher (for creators) */
        .channel-switcher-form {
            display: inline-block;
        }

        .channel-switcher-select {
            padding: 4px 6px;
            font-size: 12px;
        }

        /* ---------- LAYOUT ---------- */
        .watch-page {
            max-width: 1600px;
            margin: 24px auto;
            padding: 0 24px;
            display: grid;
            grid-template-columns: minmax(0, 2.5fr) minmax(0, 1fr);
            gap: 24px;
        }

        .player-container {
            width: 100%;
        }

        /* ---------- PLAYER ---------- */
        .player-wrapper {
            position: relative;
            width: 100%;
            aspect-ratio: 16 / 9;
            background-color: #000;
            border-radius: 12px;
            overflow: hidden;
        }

        .player-wrapper video {
            width: 100%;
            height: 100%;
            display: block;
            background-color: #000;
        }

        .custom-controls {
            position: absolute;
            left: 0;
            right: 0;
            bottom: 0;
            padding: 8px 12px;
            background: linear-gradient(to top, rgba(0,0,0,0.7), transparent);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .control-btn,
        .control-btn-link {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background-color: rgba(0, 0, 0, 0.8);
            border: none;
            color: #fff;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            text-decoration: none;
            flex-shrink: 0;
        }

        .control-btn i,
        .control-btn-link i {
            font-size: 14px;
        }

        .control-btn:hover,
        .control-btn-link:hover {
            background-color: rgba(0, 0, 0, 1);
        }

        .time-display {
            color: #fff;
            font-size: 12px;
            margin-left: 4px;
            margin-right: 8px;
            white-space: nowrap;
        }

        .seek-bar {
            flex: 1;
            -webkit-appearance: none;
            appearance: none;
            height: 4px;
            border-radius: 2px;
            background: rgba(255,255,255,0.3);
            outline: none;
        }

        .seek-bar::-webkit-slider-thumb,
        .seek-bar::-moz-range-thumb {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: #ff0000;
            cursor: pointer;
        }

        .volume-wrapper {
            display: flex;
            align-items: center;
            position: relative;
        }

        .volume-slider {
            width: 80px;
            -webkit-appearance: none;
            appearance: none;
            height: 4px;
            border-radius: 2px;
            background: rgba(255,255,255,0.3);
            outline: none;
            margin-left: 6px;
            display: none;
        }

        .volume-wrapper:hover .volume-slider {
            display: block;
        }

        .volume-slider::-webkit-slider-thumb,
        .volume-slider::-moz-range-thumb {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background: #ffffff;
            cursor: pointer;
        }

        .autoplay-toggle {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 40px;
            height: 15px;
            border-radius: 12px;
            background-color: rgba(255,255,255,0.3);
            display: flex;
            align-items: center;
            padding: 0 3px;
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        .autoplay-toggle .autoplay-knob {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background-color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 1px 3px rgba(0,0,0,0.4);
            transition: transform 0.2s ease;
        }

        .autoplay-toggle .autoplay-knob i {
            font-size: 11px;
            color: #000;
            margin-left: 1px;
        }

        .autoplay-toggle.on {
            background-color: rgb(175 169 169 / 90%);
        }

        .autoplay-toggle.on .autoplay-knob {
            transform: translateX(18px);
        }

        /* ---------- VIDEO INFO ---------- */
        .video-title {
            font-size: 18px;
            font-weight: 500;
            margin-top: 12px;
            margin-bottom: 8px;
        }

        .video-meta-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e5e5e5;
            padding-bottom: 12px;
            margin-bottom: 12px;
        }

        .channel-info {
            display: flex;
            align-items: center;
        }

        .channel-avatar-lg {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #ff0000;
            margin-right: 12px;
            overflow: hidden;
            flex-shrink: 0;
        }

        .channel-avatar-lg img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .channel-name {
            font-weight: 500;
            font-size: 14px;
        }

        .channel-name a {
            color: #030303;
            text-decoration: none;
        }

        .channel-name a:hover {
            text-decoration: underline;
        }

        .channel-subs {
            font-size: 12px;
            color: #606060;
        }

        .subscribe-btn {
            margin-left: 16px;
            padding: 10px 16px;
            border-radius: 18px;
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

        .actions-row {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .pill-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 12px;
            border-radius: 18px;
            border: none;
            background-color: #f2f2f2;
            cursor: pointer;
            font-size: 14px;
        }

        /* group like/dislike together like YouTube */
        .like-dislike-group {
            display: inline-flex;
            border-radius: 18px;
            overflow: hidden;
            background-color: #f2f2f2;
        }

        .like-dislike-group .pill-btn {
            border-radius: 0;
            background-color: transparent;
            padding: 8px 14px;
        }

        .like-dislike-group .pill-btn:first-child {
            border-right: 1px solid #dadada;
        }

        .pill-label {
            font-size: 14px;
        }

        .pill-btn i {
            font-size: 14px;
        }

        .pill-btn.active-like {
            background-color: #e3f2fd;
        }

        .pill-btn.active-dislike {
            background-color: #ffebee;
        }

        .pill-btn .count {
            font-weight: 500;
        }

        .video-stats {
            background-color: #f2f2f2;
            border-radius: 12px;
            padding: 12px;
            font-size: 14px;
            margin-bottom: 16px;
        }

        .video-description {
            margin-top: 6px;
            white-space: pre-wrap;
        }

        /* ---------- RIGHT COLUMN ---------- */
        .right-column {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .chips-row {
            display: flex;
            gap: 8px;
            margin-bottom: 4px;
        }

        .chip {
            padding: 6px 12px;
            border-radius: 14px;
            font-size: 13px;
            background-color: #f2f2f2;
            cursor: pointer;
        }

        .chip.active {
            background-color: #000;
            color: #fff;
        }

        .related-card {
            display: flex;
            cursor: pointer;
        }

        .related-thumb {
            position: relative;
            width: 168px;
            height: 94px;
            border-radius: 10px;
            overflow: hidden;
            background-color: #ddd;
            flex-shrink: 0;
        }

        .related-thumb img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .related-duration {
            position: absolute;
            bottom: 4px;
            right: 4px;
            background-color: rgba(0,0,0,0.8);
            color: #fff;
            padding: 2px 4px;
            font-size: 11px;
            border-radius: 3px;
        }

        .related-info {
            margin-left: 8px;
            font-size: 13px;
            color: #030303;
        }

        .related-title {
            font-weight: 500;
            margin-bottom: 4px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .related-channel,
        .related-meta {
            color: #606060;
            font-size: 12px;
        }

        /* ---------- ENHANCED COMMENTS SECTION ---------- */
        .comments-section {
            margin-top: 32px;
        }

        .comments-header {
            font-size: 20px;
            font-weight: 500;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 32px;
        }

        .comments-count {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .sort-comments {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 14px;
            font-weight: 500;
            color: #0f0f0f;
            cursor: pointer;
            padding: 8px 12px;
            border-radius: 18px;
            background-color: transparent;
            border: none;
            transition: background-color 0.2s;
        }

        .sort-comments:hover {
            background-color: #f2f2f2;
        }

        .add-comment-container {
            display: flex;
            gap: 16px;
            margin-bottom: 32px;
        }

        .comment-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            flex-shrink: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-weight: 500;
            font-size: 16px;
            overflow: hidden;
            position: relative;
        }

        .comment-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            position: absolute;
            top: 0;
            left: 0;
        }

        .comment-avatar-text {
            position: relative;
            z-index: 1;
        }

        .add-comment-form {
            flex: 1;
        }

        .add-comment-form textarea {
            width: 100%;
            min-height: 20px;
            padding: 0 0 8px 0;
            resize: none;
            border: none;
            border-bottom: 1px solid #0f0f0f;
            font-size: 14px;
            font-family: 'Roboto', Arial, sans-serif;
            outline: none;
            transition: border-color 0.2s;
        }

        .add-comment-form textarea:focus {
            border-bottom: 2px solid #065fd4;
        }

        .add-comment-form textarea::placeholder {
            color: #606060;
        }

        .add-comment-actions {
            margin-top: 12px;
            display: flex;
            justify-content: flex-end;
            gap: 8px;
        }

        .btn-cancel {
            background-color: transparent;
            color: #0f0f0f;
            border: none;
            padding: 10px 16px;
            border-radius: 18px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .btn-cancel:hover {
            background-color: #f2f2f2;
        }

        .btn-primary {
            background-color: #065fd4;
            color: #fff;
            border: none;
            padding: 10px 16px;
            border-radius: 18px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .btn-primary:hover {
            background-color: #0458c7;
        }

        .btn-primary:disabled {
            background-color: #f2f2f2;
            color: #909090;
            cursor: not-allowed;
        }

        .comment-row {
            display: flex;
            gap: 16px;
            margin-bottom: 24px;
        }

        .comment-body {
            flex: 1;
        }

        .comment-header {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 4px;
        }

        .comment-author {
            font-size: 13px;
            font-weight: 500;
            color: #0f0f0f;
        }

        .comment-time {
            font-size: 12px;
            color: #606060;
        }

        .comment-text {
            font-size: 14px;
            line-height: 20px;
            color: #0f0f0f;
            margin-bottom: 8px;
            word-wrap: break-word;
        }

        .comment-actions {
            display: flex;
            align-items: center;
            gap: 4px;
            margin-top: 8px;
        }

        .comment-action-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 12px;
            border-radius: 18px;
            border: none;
            background-color: transparent;
            cursor: pointer;
            font-size: 13px;
            font-weight: 500;
            color: #0f0f0f;
            transition: background-color 0.2s;
            position: relative;
        }

        .comment-action-btn:hover {
            background-color: #f2f2f2;
        }

        .comment-action-btn i {
            font-size: 16px;
        }

        .comment-like-btn.active {
            color: #065fd4;
        }

        .comment-dislike-btn.active {
            color: #f44336;
        }

        .like-count {
            font-size: 12px;
            margin-left: 2px;
        }

        /* View/Hide Replies Button */
        .view-replies-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border-radius: 18px;
            border: none;
            background-color: transparent;
            color: #065fd4;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            margin-top: 8px;
            margin-left: 56px;
            transition: background-color 0.2s;
        }

        .view-replies-btn:hover {
            background-color: #def1ff;
        }

        .view-replies-btn i {
            font-size: 18px;
            transition: transform 0.2s;
        }

        .view-replies-btn.expanded i {
            transform: rotate(180deg);
        }

        /* Reply Toggle Form */
        .reply-toggle {
            margin-top: 8px;
            display: none;
        }

        .reply-toggle.show {
            display: block;
        }

        .reply-form {
            margin-top: 12px;
            display: flex;
            gap: 16px;
        }

        .reply-form textarea {
            flex: 1;
            min-height: 20px;
            padding: 0 0 8px 0;
            resize: none;
            border: none;
            border-bottom: 1px solid #0f0f0f;
            font-size: 14px;
            font-family: 'Roboto', Arial, sans-serif;
            outline: none;
            transition: border-color 0.2s;
        }

        .reply-form textarea:focus {
            border-bottom: 2px solid #065fd4;
        }

        .reply-form-actions {
            display: flex;
            gap: 8px;
            margin-top: 8px;
        }

        /* Replies Container */
        .replies-container {
            margin-left: 56px;
            margin-top: 16px;
            display: none;
        }

        .replies-container.show {
            display: block;
        }

        .nested-comment {
            margin-bottom: 16px;
        }

        .nested-comment .comment-row {
            margin-bottom: 0;
        }

        .nested-comment .comment-avatar {
            width: 32px;
            height: 32px;
            font-size: 14px;
        }

        /* Dropdown menu for comment actions */
        .comment-menu {
            position: relative;
            display: inline-block;
        }

        .comment-menu-dropdown {
            position: absolute;
            right: 0;
            top: 32px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            padding: 4px 0;
            min-width: 180px;
            display: none;
            z-index: 20;
        }

        .comment-menu-dropdown.show {
            display: block;
        }

        .comment-menu-item button {
            width: 100%;
            padding: 8px 16px;
            border: none;
            background: transparent;
            text-align: left;
            font-size: 14px;
            cursor: pointer;
        }

        .comment-menu-item button:hover {
            background-color: #f2f2f2;
        }

        @media (max-width: 960px) {
            .watch-page {
                grid-template-columns: 1fr;
            }

            .replies-container {
                margin-left: 40px;
            }

            .view-replies-btn {
                margin-left: 40px;
            }
        }

        @media (max-width: 600px) {
            .search-container input {
                display: none;
            }

            .search-container button {
                background: none;
                border: none;
                padding: 0 10px;
            }

            .control-btn,
            .control-btn-link {
                width: 28px;
                height: 28px;
            }

            .comment-avatar {
                width: 32px;
                height: 32px;
                font-size: 14px;
            }

            .replies-container {
                margin-left: 32px;
            }

            .view-replies-btn {
                margin-left: 32px;
            }
        }
    </style>
</head>
<!-- expose roleId to JS -->
<body data-role="${empty loginuser ? '' : loginuser.roleId}">
    <!-- Reuse the header from a separate JSP -->
    <jsp:include page="header.jsp" />

    <div class="watch-page">
        <!-- LEFT: Player & info -->
        <div class="player-container">
            <div class="player-wrapper">
                <video id="videoPlayer"
                       autoplay
                       data-next-id="${nextVideoId}">
                    <source src="${pageContext.request.contextPath}/video-file?id=${video.id}" type="video/mp4">
                    Your browser does not support the video tag.
                </video>

                <!-- Autoplay toggle -->
                <div class="autoplay-toggle" id="autoplayToggle" title="Autoplay next video">
                    <div class="autoplay-knob">
                        <i class="fa-solid fa-play"></i>
                    </div>
                </div>

                <div class="custom-controls">
                    <!-- Play / Pause -->
                    <button type="button" class="control-btn" id="playPauseBtn">
                        <i class="fa-solid fa-pause"></i>
                    </button>

                    <!-- Previous video -->
                    <c:if test="${not empty prevVideoId}">
                        <a class="control-btn-link"
                           href="${pageContext.request.contextPath}/watch?id=${prevVideoId}">
                            <i class="fa-solid fa-backward-step"></i>
                        </a>
                    </c:if>

                    <!-- Next video -->
                    <c:if test="${not empty nextVideoId}">
                        <a class="control-btn-link"
                           href="${pageContext.request.contextPath}/watch?id=${nextVideoId}">
                            <i class="fa-solid fa-forward-step"></i>
                        </a>
                    </c:if>

                    <span class="time-display" id="timeDisplay">0:00 / 0:00</span>
                    <input type="range" id="seekBar" class="seek-bar" min="0" value="0">

                    <!-- Volume -->
                    <div class="volume-wrapper">
                        <button type="button" class="control-btn" id="muteBtn">
                            <i class="fa-solid fa-volume-high"></i>
                        </button>
                        <input type="range" id="volumeSlider" class="volume-slider"
                               min="0" max="1" step="0.05" value="1">
                    </div>

                    <!-- PiP -->
                    <button type="button" class="control-btn" id="pipBtn" title="Picture in picture">
                        <i class="fa-solid fa-square-arrow-up-right"></i>
                    </button>

                    <!-- Fullscreen -->
                    <button type="button" class="control-btn" id="fullscreenBtn">
                        <i class="fa-solid fa-expand"></i>
                    </button>
                </div>
            </div>

            <!-- Progress history form -->
            <form id="historyForm"
                  method="post"
                  action="${pageContext.request.contextPath}/watch"
                  style="display:none;">
                <input type="hidden" name="id" value="${video.id}">
                <input type="hidden" id="lastPositionSeconds" name="lastPositionSeconds" value="">
            </form>

            <div class="video-title">${video.title}</div>

            <div class="video-meta-row">
                <div class="channel-info">
                    <div class="channel-avatar-lg">
                        <img src="${pageContext.request.contextPath}/channel/profile?id=${video.channelId}"
                             alt="Channel"
                             onerror="this.style.display='none';">
                    </div>
                    <div>
                        <div class="channel-name">
                            <c:choose>
                                <c:when test="${not empty channel}">
                                    <a href="${pageContext.request.contextPath}/channel?id=${channel.id}">
                                        ${channel.name}
                                    </a>
                                </c:when>
                                <c:when test="${not empty video.channelName}">
                                    ${video.channelName}
                                </c:when>
                                <c:otherwise>
                                    Channel ID: ${video.channelId}
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <!-- add data-subs for JS formatting -->
                        <div class="channel-subs" data-subs="${subCount}">
                            <c:choose>
                                <c:when test="${subCount gt 0}">
                                    ${subCount} subscribers
                                </c:when>
                                <c:otherwise>0 subscribers</c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <!-- Subscribe / Your channel -->
                    <c:choose>
                        <c:when test="${isOwner}">
                            <button type="button"
                                    class="subscribe-btn subscribed"
                                    disabled>
                                Your channel
                            </button>
                        </c:when>
                        <c:otherwise>
                            <form action="${pageContext.request.contextPath}/user/subscriptions"
                                  method="get"
                                  style="display:inline;">
                                <input type="hidden" name="channelId" value="${video.channelId}">
                                <input type="hidden" name="returnUrl"
                                       value="${pageContext.request.contextPath}/watch?id=${video.id}">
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

                <!-- Like / dislike / share / save -->
                <div class="actions-row">
                    <c:choose>
                        <c:when test="${not empty loginuser}">
                            <!-- YouTube-style like/dislike group -->
                            <div class="like-dislike-group">
                                <!-- Like -->
                                <form action="${pageContext.request.contextPath}/user/video-reaction"
                                      method="post"
                                      style="display:inline;">
                                    <input type="hidden" name="videoId" value="${video.id}">
                                    <input type="hidden" name="reaction" value="0">
                                    <input type="hidden" name="returnUrl"
                                           value="${pageContext.request.contextPath}/watch?id=${video.id}"/>
                                    <button type="submit"
                                            class="pill-btn ${userReaction == 0 ? 'active-like' : ''}">
                                        <i class="fa-regular fa-thumbs-up"></i>
                                        <!-- add data-likes for JS formatting -->
                                        <span class="count video-like-count"
                                              data-likes="${likeCount == null ? 0 : likeCount}">
                                            <c:out value="${likeCount == null ? 0 : likeCount}"/>
                                        </span>
                                    </button>
                                </form>

                                <!-- Dislike (no count, just label) -->
                                <form action="${pageContext.request.contextPath}/user/video-reaction"
                                      method="post"
                                      style="display:inline;">
                                    <input type="hidden" name="videoId" value="${video.id}">
                                    <input type="hidden" name="reaction" value="1">
                                    <input type="hidden" name="returnUrl"
                                           value="${pageContext.request.contextPath}/watch?id=${video.id}"/>
                                    <button type="submit"
                                            class="pill-btn ${userReaction == 1 ? 'active-dislike' : ''}">
                                        <i class="fa-regular fa-thumbs-down"></i>
                                        <span class="pill-label"></span>
                                    </button>
                                </form>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="like-dislike-group">
                                <a href="${pageContext.request.contextPath}/login"
                                   style="text-decoration:none;">
                                    <button type="button" class="pill-btn">
                                        <i class="fa-regular fa-thumbs-up"></i>
                                        <!-- add data-likes for JS formatting -->
                                        <span class="count video-like-count"
                                              data-likes="${likeCount == null ? 0 : likeCount}">
                                            <c:out value="${likeCount == null ? 0 : likeCount}"/>
                                        </span>
                                    </button>
                                </a>
                                <a href="${pageContext.request.contextPath}/login"
                                   style="text-decoration:none;">
                                    <button type="button" class="pill-btn">
                                        <i class="fa-regular fa-thumbs-down"></i>
                                        <span class="pill-label">Dislike</span>
                                    </button>
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <!-- Save -->
                    <c:choose>
                        <c:when test="${not empty loginuser}">
                            <form action="${pageContext.request.contextPath}/user/save-video"
                                  method="post"
                                  style="display:inline;">
                                <input type="hidden" name="videoId" value="${video.id}">
                                <input type="hidden" name="returnUrl"
                                       value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                <c:choose>
                                    <c:when test="${saved}">
                                        <input type="hidden" name="action" value="remove">
                                        <button type="submit" class="pill-btn">
                                            <i class="fa-solid fa-check"></i> Saved
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <input type="hidden" name="action" value="add">
                                        <button type="submit" class="pill-btn">
                                            <i class="fa-regular fa-bookmark"></i> Save
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/login"
                               style="text-decoration:none;">
                                <button type="button" class="pill-btn">
                                    <i class="fa-regular fa-bookmark"></i> Save
                                </button>
                            </a>
                        </c:otherwise>
                    </c:choose>

                </div>
            </div>

            <!-- Video stats & description -->
            <div class="video-stats">
                <div>
                    <!-- wrap views in span with data-views for JS formatting -->
                    <span class="view-count"
                          data-views="${video.view}">${video.view}</span> views •
                    <c:choose>
                        <c:when test="${not empty video.timeAgo}">
                            ${video.timeAgo}
                        </c:when>
                        <c:otherwise>
                            <fmt:formatDate value="${video.createdAt}" pattern="yyyy-MM-dd"/>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="video-description">
                    <c:out value="${video.description}"/>
                </div>
            </div>

            <!-- ============ ENHANCED COMMENTS SECTION ============ -->
            <div class="comments-section">
                <div class="comments-header">
                    <div class="comments-count">
                        <c:out value="${fn:length(comments)}"/> Comments
                    </div>
                    <button class="sort-comments">
                        <i class="fas fa-bars-staggered"></i>
                        <span>Sort by</span>
                    </button>
                </div>

                <!-- Top-level comment box (creators with channels only) -->
                <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                    <div class="add-comment-container">
                        <div class="comment-avatar">
                            <c:if test="${not empty currentChannelId}">
                                <img src="${pageContext.request.contextPath}/channel/profile?id=${currentChannelId}"
                                     alt="Avatar"
                                     onerror="this.style.display='none';">
                            </c:if>
                            <span class="comment-avatar-text">
                                <c:if test="${not empty loginuser}">
                                    ${fn:substring(loginuser.firstName,0,1)}
                                </c:if>
                            </span>
                        </div>
                        <form class="add-comment-form"
                              method="post"
                              action="${pageContext.request.contextPath}/comment">
                            <textarea name="comment"
                                      placeholder="Add a comment..."
                                      required
                                      rows="1"></textarea>
                            <input type="hidden" name="videoId" value="${video.id}">
                            <input type="hidden" name="returnUrl"
                                   value="${pageContext.request.contextPath}/watch?id=${video.id}">
                            <div class="add-comment-actions">
                                <button type="button" class="btn-cancel">Cancel</button>
                                <button type="submit" class="btn-primary">Comment</button>
                            </div>
                        </form>
                    </div>
                </c:if>

                <!-- ROOT COMMENTS -->
                <c:forEach var="comment" items="${comments}" varStatus="commentStatus">
                    <div class="comment-row">
                        <div class="comment-avatar">
                            <c:if test="${not empty comment.channelId}">
                                <img src="${pageContext.request.contextPath}/channel/profile?id=${comment.channelId}"
                                     alt="Avatar"
                                     onerror="this.style.display='none';">
                            </c:if>
                            <span class="comment-avatar-text">
                                ${fn:substring(comment.channelName != null ? comment.channelName : 'U',0,1)}
                            </span>
                        </div>
                        <div class="comment-body">
                            <div class="comment-header">
                                <span class="comment-author">
                                    <c:out value="${comment.channelName != null ? comment.channelName : 'Unknown channel'}"/>
                                </span>
                                <span class="comment-time">
                                    <c:choose>
                                        <c:when test="${not empty comment.editedAt}">
                                            ${comment.editedTimeAgo} · edited
                                        </c:when>
                                        <c:otherwise>
                                            ${comment.timeAgo}
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </div>

                            <!-- display text -->
                            <div class="comment-text" id="comment-text-${comment.id}">
                                <c:out value="${comment.comment}"/>
                            </div>

                            <!-- inline edit form (hidden) -->
                            <div class="comment-edit-form" id="comment-edit-${comment.id}" style="display:none;">
                                <form method="post"
                                      action="${pageContext.request.contextPath}/comment-update">
                                    <textarea name="comment"
                                              rows="1"
                                              required><c:out value="${comment.comment}"/></textarea>
                                    <input type="hidden" name="commentId" value="${comment.id}">
                                    <input type="hidden" name="action" value="edit">
                                    <input type="hidden" name="returnUrl"
                                           value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                    <div class="reply-form-actions">
                                        <button type="button"
                                                class="btn-cancel"
                                                onclick="cancelCommentEdit(${comment.id})">
                                            Cancel
                                        </button>
                                        <button type="submit" class="btn-primary">Save</button>
                                    </div>
                                </form>
                            </div>

                            <div class="comment-actions">
                                <c:choose>
                                    <c:when test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels && not empty currentChannelId}">
                                        <!-- LIKE -->
                                        <form action="${pageContext.request.contextPath}/comment-like"
                                              method="post"
                                              style="display:inline;">
                                            <input type="hidden" name="commentId" value="${comment.id}"/>
                                            <input type="hidden" name="action"
                                                   value="${comment.likedByCurrentChannel ? 'remove' : 'like'}"/>
                                            <input type="hidden" name="returnUrl"
                                                   value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                            <button type="submit"
                                                    class="comment-action-btn comment-like-btn ${comment.likedByCurrentChannel ? 'active' : ''}">
                                                <i class="${comment.likedByCurrentChannel ? 'fa-solid' : 'fa-regular'} fa-thumbs-up"></i>
                                                <span class="like-count">
                                                    <c:out value="${comment.likeCount}"/>
                                                </span>
                                            </button>
                                        </form>

                                        <!-- UNLIKE -->
                                        <form action="${pageContext.request.contextPath}/comment-like"
                                              method="post"
                                              style="display:inline;">
                                            <input type="hidden" name="commentId" value="${comment.id}"/>
                                            <input type="hidden" name="action"
                                                   value="${comment.dislikedByCurrentChannel ? 'remove' : 'unlike'}"/>
                                            <input type="hidden" name="returnUrl"
                                                   value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                            <button type="submit"
                                                    class="comment-action-btn comment-dislike-btn ${comment.dislikedByCurrentChannel ? 'active' : ''}">
                                                <i class="${comment.dislikedByCurrentChannel ? 'fa-solid' : 'fa-regular'} fa-thumbs-down"></i>
                                                <span class="like-count">
                                                    <c:out value="${comment.dislikeCount}"/>
                                                </span>
                                            </button>
                                        </form>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/login" style="text-decoration:none;">
                                            <button type="button" class="comment-action-btn comment-like-btn">
                                                <i class="fa-regular fa-thumbs-up"></i>
                                                <span class="like-count">
                                                    <c:out value="${comment.likeCount}"/>
                                                </span>
                                            </button>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/login" style="text-decoration:none;">
                                            <button type="button" class="comment-action-btn comment-dislike-btn">
                                                <i class="fa-regular fa-thumbs-down"></i>
                                                <span class="like-count">
                                                    <c:out value="${comment.dislikeCount}"/>
                                                </span>
                                            </button>
                                        </a>
                                    </c:otherwise>
                                </c:choose>

                                <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                                    <button class="comment-action-btn" onclick="toggleReplyForm('reply-form-${comment.id}')">
                                        Reply
                                    </button>
                                </c:if>

                                <!-- Dropdown edit/delete for owner -->
                                <c:if test="${not empty currentChannelId && comment.channelId == currentChannelId}">
                                    <div class="comment-menu">
                                        <button type="button"
                                                class="comment-action-btn"
                                                onclick="toggleCommentMenu('menu-${comment.id}', event)">
                                            <i class="fa-solid fa-ellipsis-vertical"></i>
                                        </button>

                                        <div class="comment-menu-dropdown" id="menu-${comment.id}">
                                            <div class="comment-menu-item">
                                                <button type="button"
                                                        onclick="enterCommentEditMode(${comment.id})">
                                                    Edit
                                                </button>
                                            </div>
                                            <div class="comment-menu-item">
                                                <form method="post"
                                                      action="${pageContext.request.contextPath}/comment-update"
                                                      onsubmit="return confirm('Delete this comment?');">
                                                    <input type="hidden" name="commentId" value="${comment.id}">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="returnUrl"
                                                           value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                                    <button type="submit">Delete</button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </c:if>

                                <!-- Non-owner simple icon (no menu) -->
                                <c:if test="${empty currentChannelId || comment.channelId != currentChannelId}">
                                    <button class="comment-action-btn">
                                        <i class="fa-solid fa-ellipsis-vertical"></i>
                                    </button>
                                </c:if>
                            </div>

                            <!-- Reply form for root comment -->
                            <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                                <div class="reply-toggle" id="reply-form-${comment.id}">
                                    <div class="reply-form">
                                        <div class="comment-avatar" style="width: 32px; height: 32px; font-size: 14px;">
                                            <c:if test="${not empty currentChannelId}">
                                                <img src="${pageContext.request.contextPath}/channel/profile?id=${currentChannelId}"
                                                     alt="Avatar"
                                                     onerror="this.style.display='none';">
                                            </c:if>
                                            <span class="comment-avatar-text">
                                                ${fn:substring(loginuser.firstName,0,1)}
                                            </span>
                                        </div>
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/comment"
                                              style="flex: 1;">
                                            <textarea name="comment"
                                                      placeholder="Add a reply..."
                                                      required
                                                      rows="1"></textarea>
                                            <input type="hidden" name="videoId" value="${video.id}">
                                            <input type="hidden" name="parentId" value="${comment.id}">
                                            <input type="hidden" name="returnUrl"
                                                   value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                            <div class="reply-form-actions">
                                                <button type="button" class="btn-cancel"
                                                        onclick="toggleReplyForm('reply-form-${comment.id}')">
                                                    Cancel
                                                </button>
                                                <button type="submit" class="btn-primary">Reply</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <!-- View Replies Button (Show only if there are replies) -->
                    <c:if test="${not empty comment.replies && fn:length(comment.replies) > 0}">
                        <button class="view-replies-btn"
                                data-count="${comment.totalReplyCount}"
                                onclick="toggleReplies('replies-${comment.id}', this)">
                            <i class="fa-solid fa-caret-down"></i>
                            <span class="reply-count">
                                ${comment.totalReplyCount}
                                ${comment.totalReplyCount == 1 ? 'reply' : 'replies'}
                            </span>
                        </button>

                        <!-- NESTED REPLIES Container (Hidden by default) -->
                        <div class="replies-container" id="replies-${comment.id}">
                            <c:forEach var="reply1" items="${comment.replies}">
                                <div class="nested-comment">
                                    <div class="comment-row">
                                        <div class="comment-avatar" style="width: 32px; height: 32px; font-size: 14px;">
                                            <c:if test="${not empty reply1.channelId}">
                                                <img src="${pageContext.request.contextPath}/channel/profile?id=${reply1.channelId}"
                                                     alt="Avatar"
                                                     onerror="this.style.display='none';">
                                            </c:if>
                                            <span class="comment-avatar-text">
                                                ${fn:substring(reply1.channelName != null ? reply1.channelName : 'U',0,1)}
                                            </span>
                                        </div>
                                        <div class="comment-body">
                                            <div class="comment-header">
                                                <span class="comment-author">
                                                    <c:out value="${reply1.channelName != null ? reply1.channelName : 'Unknown channel'}"/>
                                                </span>
                                                <span class="comment-time">
                                                    <c:choose>
                                                        <c:when test="${not empty reply1.editedAt}">
                                                            ${reply1.editedTimeAgo} · edited
                                                        </c:when>
                                                        <c:otherwise>
                                                            ${reply1.timeAgo}
                                                        </c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </div>

                                            <!-- level 1 text -->
                                            <div class="comment-text" id="comment-text-${reply1.id}">
                                                <c:out value="${reply1.comment}"/>
                                            </div>

                                            <!-- level 1 edit form -->
                                            <div class="comment-edit-form" id="comment-edit-${reply1.id}" style="display:none;">
                                                <form method="post"
                                                      action="${pageContext.request.contextPath}/comment-update">
                                                    <textarea name="comment"
                                                              rows="1"
                                                              required><c:out value="${reply1.comment}"/></textarea>
                                                    <input type="hidden" name="commentId" value="${reply1.id}">
                                                    <input type="hidden" name="action" value="edit">
                                                    <input type="hidden" name="returnUrl"
                                                           value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                                    <div class="reply-form-actions">
                                                        <button type="button"
                                                                class="btn-cancel"
                                                                onclick="cancelCommentEdit(${reply1.id})">
                                                            Cancel
                                                        </button>
                                                        <button type="submit" class="btn-primary">Save</button>
                                                    </div>
                                                </form>
                                            </div>

                                            <div class="comment-actions">
                                                <c:choose>
                                                    <c:when test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels && not empty currentChannelId}">
                                                        <!-- LIKE -->
                                                        <form action="${pageContext.request.contextPath}/comment-like"
                                                              method="post"
                                                              style="display:inline;">
                                                            <input type="hidden" name="commentId" value="${reply1.id}"/>
                                                            <input type="hidden" name="action"
                                                                   value="${reply1.likedByCurrentChannel ? 'remove' : 'like'}"/>
                                                            <input type="hidden" name="returnUrl"
                                                                   value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                                            <button type="submit"
                                                                    class="comment-action-btn comment-like-btn ${reply1.likedByCurrentChannel ? 'active' : ''}">
                                                                <i class="${reply1.likedByCurrentChannel ? 'fa-solid' : 'fa-regular'} fa-thumbs-up"></i>
                                                                <span class="like-count">
                                                                    <c:out value="${reply1.likeCount}"/>
                                                                </span>
                                                            </button>
                                                        </form>

                                                        <!-- UNLIKE -->
                                                        <form action="${pageContext.request.contextPath}/comment-like"
                                                              method="post"
                                                              style="display:inline;">
                                                            <input type="hidden" name="commentId" value="${reply1.id}"/>
                                                            <input type="hidden" name="action"
                                                                   value="${reply1.dislikedByCurrentChannel ? 'remove' : 'unlike'}"/>
                                                            <input type="hidden" name="returnUrl"
                                                                   value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                                            <button type="submit"
                                                                    class="comment-action-btn comment-dislike-btn ${reply1.dislikedByCurrentChannel ? 'active' : ''}">
                                                                <i class="${reply1.dislikedByCurrentChannel ? 'fa-solid' : 'fa-regular'} fa-thumbs-down"></i>
                                                                <span class="like-count">
                                                                    <c:out value="${reply1.dislikeCount}"/>
                                                                </span>
                                                            </button>
                                                        </form>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="${pageContext.request.contextPath}/login" style="text-decoration:none;">
                                                            <button type="button" class="comment-action-btn comment-like-btn">
                                                                <i class="fa-regular fa-thumbs-up"></i>
                                                                <span class="like-count">
                                                                    <c:out value="${reply1.likeCount}"/>
                                                                </span>
                                                            </button>
                                                        </a>
                                                        <a href="${pageContext.request.contextPath}/login" style="text-decoration:none;">
                                                            <button type="button" class="comment-action-btn comment-dislike-btn">
                                                                <i class="fa-regular fa-thumbs-down"></i>
                                                                <span class="like-count">
                                                                    <c:out value="${reply1.dislikeCount}"/>
                                                                </span>
                                                            </button>
                                                        </a>
                                                    </c:otherwise>
                                                </c:choose>

                                                <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                                                    <button class="comment-action-btn"
                                                            onclick="toggleReplyForm('reply-form-${reply1.id}')">
                                                        Reply
                                                    </button>
                                                </c:if>

                                                <!-- dropdown for owner (reply1) -->
                                                <c:if test="${not empty currentChannelId && reply1.channelId == currentChannelId}">
                                                    <div class="comment-menu">
                                                        <button type="button"
                                                                class="comment-action-btn"
                                                                onclick="toggleCommentMenu('menu-${reply1.id}', event)">
                                                            <i class="fa-solid fa-ellipsis-vertical"></i>
                                                        </button>

                                                        <div class="comment-menu-dropdown" id="menu-${reply1.id}">
                                                            <div class="comment-menu-item">
                                                                <button type="button"
                                                                        onclick="enterCommentEditMode(${reply1.id})">
                                                                    Edit
                                                                </button>
                                                            </div>
                                                            <div class="comment-menu-item">
                                                                <form method="post"
                                                                      action="${pageContext.request.contextPath}/comment-update"
                                                                      onsubmit="return confirm('Delete this comment?');">
                                                                    <input type="hidden" name="commentId" value="${reply1.id}">
                                                                    <input type="hidden" name="action" value="delete">
                                                                    <input type="hidden" name="returnUrl"
                                                                           value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                                                    <button type="submit">Delete</button>
                                                                </form>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:if>

                                                <c:if test="${empty currentChannelId || reply1.channelId != currentChannelId}">
                                                    <button class="comment-action-btn">
                                                        <i class="fa-solid fa-ellipsis-vertical"></i>
                                                    </button>
                                                </c:if>
                                            </div>

                                            <!-- Reply form for level 1 -->
                                            <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                                                <div class="reply-toggle" id="reply-form-${reply1.id}">
                                                    <div class="reply-form">
                                                        <div class="comment-avatar"
                                                             style="width: 32px; height: 32px; font-size: 14px;">
                                                            <c:if test="${not empty currentChannelId}">
                                                                <img src="${pageContext.request.contextPath}/channel/profile?id=${currentChannelId}"
                                                                     alt="Avatar"
                                                                     onerror="this.style.display='none';">
                                                            </c:if>
                                                            <span class="comment-avatar-text">
                                                                ${fn:substring(loginuser.firstName,0,1)}
                                                            </span>
                                                        </div>
                                                        <form method="post"
                                                              action="${pageContext.request.contextPath}/comment"
                                                              style="flex: 1;">
                                                            <textarea name="comment"
                                                                      placeholder="Add a reply..."
                                                                      required
                                                                      rows="1"></textarea>
                                                            <input type="hidden" name="videoId" value="${video.id}">
                                                            <input type="hidden" name="parentId" value="${reply1.id}">
                                                            <input type="hidden" name="returnUrl"
                                                                   value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                                            <div class="reply-form-actions">
                                                                <button type="button" class="btn-cancel"
                                                                        onclick="toggleReplyForm('reply-form-${reply1.id}')">
                                                                    Cancel
                                                                </button>
                                                                <button type="submit" class="btn-primary">Reply</button>
                                                            </div>
                                                        </form>
                                                    </div>
                                                </div>
                                            </c:if>

                                            <!-- LEVEL 2 REPLIES -->
                                            <c:if test="${not empty reply1.replies}">
                                                <c:forEach var="reply2" items="${reply1.replies}">
                                                    <div class="nested-comment"
                                                         style="margin-left: 40px; margin-top: 12px;">
                                                        <div class="comment-row">
                                                            <div class="comment-avatar"
                                                                 style="width: 32px; height: 32px; font-size: 14px;">
                                                                <c:if test="${not empty reply2.channelId}">
                                                                    <img src="${pageContext.request.contextPath}/channel/profile?id=${reply2.channelId}"
                                                                         alt="Avatar"
                                                                         onerror="this.style.display='none';">
                                                                </c:if>
                                                                <span class="comment-avatar-text">
                                                                    ${fn:substring(reply2.channelName != null ? reply2.channelName : 'U',0,1)}
                                                                </span>
                                                            </div>
                                                            <div class="comment-body">
                                                                <div class="comment-header">
                                                                    <span class="comment-author">
                                                                        <c:out value="${reply2.channelName != null ? reply2.channelName : 'Unknown channel'}"/>
                                                                    </span>
                                                                    <span class="comment-time">
                                                                        <c:choose>
                                                                            <c:when test="${not empty reply2.editedAt}">
                                                                                ${reply2.editedTimeAgo} · edited
                                                                            </c:when>
                                                                            <c:otherwise>
                                                                                ${reply2.timeAgo}
                                                                            </c:otherwise>
                                                                        </c:choose>
                                                                    </span>
                                                                </div>

                                                                <!-- level 2 text -->
                                                                <div class="comment-text" id="comment-text-${reply2.id}">
                                                                    <c:out value="${reply2.comment}"/>
                                                                </div>

                                                                <!-- level 2 edit form -->
                                                                <div class="comment-edit-form" id="comment-edit-${reply2.id}" style="display:none;">
                                                                    <form method="post"
                                                                          action="${pageContext.request.contextPath}/comment-update">
                                                                        <textarea name="comment"
                                                                                  rows="1"
                                                                                  required><c:out value="${reply2.comment}"/></textarea>
                                                                        <input type="hidden" name="commentId" value="${reply2.id}">
                                                                        <input type="hidden" name="action" value="edit">
                                                                        <input type="hidden" name="returnUrl"
                                                                               value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                                                        <div class="reply-form-actions">
                                                                            <button type="button"
                                                                                    class="btn-cancel"
                                                                                    onclick="cancelCommentEdit(${reply2.id})">
                                                                                Cancel
                                                                            </button>
                                                                            <button type="submit"
                                                                                    class="btn-primary">
                                                                                Save
                                                                            </button>
                                                                        </div>
                                                                    </form>
                                                                </div>

                                                                <div class="comment-actions">
                                                                    <c:choose>
                                                                        <c:when test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels && not empty currentChannelId}">
                                                                            <!-- LIKE -->
                                                                            <form action="${pageContext.request.contextPath}/comment-like"
                                                                                  method="post"
                                                                                  style="display:inline;">
                                                                                <input type="hidden" name="commentId" value="${reply2.id}"/>
                                                                                <input type="hidden" name="action"
                                                                                       value="${reply2.likedByCurrentChannel ? 'remove' : 'like'}"/>
                                                                                <input type="hidden" name="returnUrl"
                                                                                       value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                                                                <button type="submit"
                                                                                        class="comment-action-btn comment-like-btn ${reply2.likedByCurrentChannel ? 'active' : ''}">
                                                                                    <i class="${reply2.likedByCurrentChannel ? 'fa-solid' : 'fa-regular'} fa-thumbs-up"></i>
                                                                                    <span class="like-count">
                                                                                        <c:out value="${reply2.likeCount}"/>
                                                                                    </span>
                                                                                </button>
                                                                            </form>

                                                                            <!-- UNLIKE -->
                                                                            <form action="${pageContext.request.contextPath}/comment-like"
                                                                                  method="post"
                                                                                  style="display:inline;">
                                                                                <input type="hidden" name="commentId" value="${reply2.id}"/>
                                                                                <input type="hidden" name="action"
                                                                                       value="${reply2.dislikedByCurrentChannel ? 'remove' : 'unlike'}"/>
                                                                                <input type="hidden" name="returnUrl"
                                                                                       value="${pageContext.request.contextPath}/watch?id=${video.id}"/>

                                                                                <button type="submit"
                                                                                        class="comment-action-btn comment-dislike-btn ${reply2.dislikedByCurrentChannel ? 'active' : ''}">
                                                                                    <i class="${reply2.dislikedByCurrentChannel ? 'fa-solid' : 'fa-regular'} fa-thumbs-down"></i>
                                                                                    <span class="like-count">
                                                                                        <c:out value="${reply2.dislikeCount}"/>
                                                                                    </span>
                                                                                </button>
                                                                            </form>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <a href="${pageContext.request.contextPath}/login" style="text-decoration:none;">
                                                                                <button type="button" class="comment-action-btn comment-like-btn">
                                                                                    <i class="fa-regular fa-thumbs-up"></i>
                                                                                    <span class="like-count">
                                                                                        <c:out value="${reply2.likeCount}"/>
                                                                                    </span>
                                                                                </button>
                                                                            </a>
                                                                            <a href="${pageContext.request.contextPath}/login" style="text-decoration:none;">
                                                                                <button type="button" class="comment-action-btn comment-dislike-btn">
                                                                                    <i class="fa-regular fa-thumbs-down"></i>
                                                                                    <span class="like-count">
                                                                                        <c:out value="${reply2.dislikeCount}"/>
                                                                                    </span>
                                                                                </button>
                                                                            </a>
                                                                        </c:otherwise>
                                                                    </c:choose>

                                                                    <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                                                                        <button class="comment-action-btn"
                                                                                onclick="toggleReplyForm('reply-form-${reply2.id}')">
                                                                            Reply
                                                                        </button>
                                                                    </c:if>

                                                                    <!-- dropdown for owner (reply2) -->
                                                                    <c:if test="${not empty currentChannelId && reply2.channelId == currentChannelId}">
                                                                        <div class="comment-menu">
                                                                            <button type="button"
                                                                                    class="comment-action-btn"
                                                                                    onclick="toggleCommentMenu('menu-${reply2.id}', event)">
                                                                                <i class="fa-solid fa-ellipsis-vertical"></i>
                                                                            </button>

                                                                            <div class="comment-menu-dropdown" id="menu-${reply2.id}">
                                                                                <div class="comment-menu-item">
                                                                                    <button type="button"
                                                                                            onclick="enterCommentEditMode(${reply2.id})">
                                                                                        Edit
                                                                                    </button>
                                                                                </div>
                                                                                <div class="comment-menu-item">
                                                                                    <form method="post"
                                                                                          action="${pageContext.request.contextPath}/comment-update"
                                                                                          onsubmit="return confirm('Delete this comment?');">
                                                                                        <input type="hidden" name="commentId" value="${reply2.id}">
                                                                                        <input type="hidden" name="action" value="delete">
                                                                                        <input type="hidden" name="returnUrl"
                                                                                               value="${pageContext.request.contextPath}/watch?id=${video.id}">
                                                                                        <button type="submit">Delete</button>
                                                                                    </form>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </c:if>

                                                                    <c:if test="${empty currentChannelId || reply2.channelId != currentChannelId}">
                                                                        <button class="comment-action-btn">
                                                                            <i class="fa-solid fa-ellipsis-vertical"></i>
                                                                        </button>
                                                                    </c:if>
                                                                </div>

                                                                <!-- Reply form for level 2 -->
                                                                <c:if test="${not empty loginuser && loginuser.roleId == 2 && not empty myChannels}">
                                                                    <div class="reply-toggle" id="reply-form-${reply2.id}">
                                                                        <div class="reply-form">
                                                                            <div class="comment-avatar"
                                                                                 style="width: 32px; height: 32px; font-size: 14px;">
                                                                                <c:if test="${not empty currentChannelId}">
                                                                                    <img src="${pageContext.request.contextPath}/channel/profile?id=${currentChannelId}"
                                                                                         alt="Avatar"
                                                                                         onerror="this.style.display='none';">
                                                                                </c:if>
                                                                                <span class="comment-avatar-text">
                                                                                    ${fn:substring(loginuser.firstName,0,1)}
                                                                                </span>
                                                                            </div>
                                                                            <form method="post"
                                                                                  action="${pageContext.request.contextPath}/comment"
                                                                                  style="flex: 1;">
                                                                                <textarea name="comment"
                                                                                          placeholder="Add a reply..."
                                                                                          required
                                                                                          rows="1"></textarea>
                                                                                <input type="hidden" name="videoId"
                                                                                       value="${video.id}">
                                                                                <input type="hidden" name="parentId"
                                                                                       value="${reply2.id}">
                                                                                <input type="hidden" name="returnUrl"
                                                                                       value="${pageContext.request.contextPath}/watch?id=${video.id}"/>
                                                                                <div class="reply-form-actions">
                                                                                    <button type="button" class="btn-cancel"
                                                                                            onclick="toggleReplyForm('reply-form-${reply2.id}')">
                                                                                        Cancel
                                                                                    </button>
                                                                                    <button type="submit"
                                                                                            class="btn-primary">
                                                                                        Reply
                                                                                    </button>
                                                                                </div>
                                                                            </form>
                                                                        </div>
                                                                    </div>
                                                                </c:if>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:if>
                </c:forEach>
            </div>
            <!-- ========== END ENHANCED COMMENTS SECTION ========== -->
        </div>

        <!-- RIGHT: Related videos -->
        <div class="right-column">
            <div class="chips-row">
                <div class="chip active">Related video</div>
                <!-- <div class="chip">From this channel</div>
                <div class="chip">Pop Music</div> -->
            </div>

            <c:forEach var="rv" items="${relatedVideos}">
                <a href="${pageContext.request.contextPath}/watch?id=${rv.id}"
                   style="text-decoration:none;color:inherit;">
                    <div class="related-card">
                        <div class="related-thumb">
                            <img src="${pageContext.request.contextPath}/thumbnail?id=${rv.id}"
                                 alt="${rv.title}">
                            <div class="related-duration"
                                 data-duration="${rv.durationSeconds}">
                                <c:if test="${empty rv.durationSeconds}">0:00</c:if>
                            </div>
                        </div>
                        <div class="related-info">
                            <div class="related-title">${rv.title}</div>
                            <div class="related-channel">
                                <c:choose>
                                    <c:when test="${not empty rv.channelName}">
                                        ${rv.channelName}
                                    </c:when>
                                    <c:otherwise>
                                        Channel ID: ${rv.channelId}
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="related-meta">
                                <!-- wrap views in span with data-views for JS formatting -->
                                <span class="view-count"
                                      data-views="${rv.view}">${rv.view}</span> views •
                                <c:choose>
                                    <c:when test="${not empty rv.timeAgo}">
                                        ${rv.timeAgo}
                                    </c:when>
                                    <c:otherwise>
                                        <fmt:formatDate value="${rv.createdAt}" pattern="yyyy-MM-dd"/>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </a>
            </c:forEach>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {
            const video = document.getElementById('videoPlayer');
            const playPauseBtn = document.getElementById('playPauseBtn');
            const playPauseIcon = playPauseBtn.querySelector('i');
            const seekBar = document.getElementById('seekBar');
            const timeDisplay = document.getElementById('timeDisplay');
            const muteBtn = document.getElementById('muteBtn');
            const muteIcon = muteBtn.querySelector('i');
            const volumeSlider = document.getElementById('volumeSlider');
            const fullscreenBtn = document.getElementById('fullscreenBtn');
            const pipBtn = document.getElementById('pipBtn');
            const pipIcon = pipBtn ? pipBtn.querySelector('i') : null;
            const historyForm = document.getElementById('historyForm');
            const lastPosInput = document.getElementById('lastPositionSeconds');
            const isLoggedIn = ${not empty loginuser};

            const autoplayToggle = document.getElementById('autoplayToggle');
            const nextVideoId = video.dataset.nextId;
            const baseWatchUrl = '${pageContext.request.contextPath}/watch?id=';
            let autoplayOn = true;

            if (autoplayToggle) {
                autoplayToggle.classList.add('on');
                autoplayToggle.addEventListener('click', function (e) {
                    e.stopPropagation();
                    autoplayOn = !autoplayOn;
                    autoplayToggle.classList.toggle('on', autoplayOn);
                });
            }

            function formatTime(seconds) {
                if (isNaN(seconds)) return "0:00";
                const s = Math.floor(seconds % 60);
                const m = Math.floor(seconds / 60);
                return m + ":" + (s < 10 ? "0" + s : s);
            }

            playPauseBtn.addEventListener('click', function () {
                if (video.paused) video.play(); else video.pause();
            });

            video.addEventListener('click', function () {
                playPauseBtn.click();
            });

            video.addEventListener('play', function () {
                playPauseIcon.classList.replace('fa-play', 'fa-pause');
            });

            video.addEventListener('pause', function () {
                playPauseIcon.classList.replace('fa-pause', 'fa-play');
                sendProgress();
            });

            video.addEventListener('loadedmetadata', function () {
                seekBar.max = video.duration || 0;
                timeDisplay.textContent =
                    formatTime(0) + " / " + formatTime(video.duration || 0);
            });

            video.addEventListener('timeupdate', function () {
                seekBar.value = video.currentTime;
                timeDisplay.textContent =
                    formatTime(video.currentTime) + " / " + formatTime(video.duration || 0);
            });

            seekBar.addEventListener('input', function () {
                video.currentTime = seekBar.value;
            });

            volumeSlider.addEventListener('input', function () {
                video.volume = volumeSlider.value;
                if (video.volume === 0) {
                    muteIcon.classList.replace('fa-volume-high', 'fa-volume-xmark');
                } else {
                    muteIcon.classList.replace('fa-volume-xmark', 'fa-volume-high');
                }
            });

            muteBtn.addEventListener('click', function (e) {
                e.stopPropagation();
                video.muted = !video.muted;
                if (video.muted || video.volume === 0) {
                    muteIcon.classList.replace('fa-volume-high', 'fa-volume-xmark');
                } else {
                    muteIcon.classList.replace('fa-volume-xmark', 'fa-volume-high');
                }
            });

            fullscreenBtn.addEventListener('click', function () {
                if (!document.fullscreenElement) {
                    (video.requestFullscreen || video.webkitRequestFullscreen).call(video);
                } else {
                    (document.exitFullscreen || document.webkitExitFullscreen).call(document);
                }
            });

            // PiP support
            if (!('pictureInPictureEnabled' in document) && pipBtn) {
                pipBtn.style.display = 'none';
            }

            async function togglePiP() {
                if (!pipBtn || !('pictureInPictureEnabled' in document)) return;
                try {
                    if (document.pictureInPictureElement) {
                        await document.exitPictureInPicture();
                    } else {
                        if (video.readyState === 0) {
                            await video.play().catch(() => {});
                        }
                        await video.requestPictureInPicture();
                    }
                } catch (err) {
                }
            }

            if (pipBtn) {
                pipBtn.addEventListener('click', function (e) {
                    e.stopPropagation();
                    togglePiP();
                });
            }

            if (pipIcon) {
                video.addEventListener('enterpictureinpicture', function () {
                    pipIcon.classList.replace('fa-square-arrow-up-right', 'fa-square-minus');
                });
                video.addEventListener('leavepictureinpicture', function () {
                    pipIcon.classList.replace('fa-square-minus', 'fa-square-arrow-up-right');
                });
            }

            function sendProgress() {
                if (!isLoggedIn || !historyForm || !lastPosInput) return;
                lastPosInput.value = Math.floor(video.currentTime || 0);
                const formData = new FormData(historyForm);
                fetch(historyForm.action, {
                    method: 'POST',
                    body: formData
                }).catch(() => {});
            }

            video.addEventListener('ended', function () {
                sendProgress();
                if (nextVideoId && autoplayOn) {
                    window.location.href = baseWatchUrl + nextVideoId;
                }
            });

            // Format related video durations
            function formatDurationLabel(totalSeconds) {
                if (!totalSeconds || isNaN(totalSeconds) || totalSeconds < 0) {
                    return '0:00';
                }
                totalSeconds = Math.floor(totalSeconds);
                const hours = Math.floor(totalSeconds / 3600);
                const minutes = Math.floor((totalSeconds % 3600) / 60);
                const secs = totalSeconds % 60;
                if (hours > 0) {
                    return hours + ':' +
                        String(minutes).padStart(2, '0') + ':' +
                        String(secs).padStart(2, '0');
                } else {
                    return minutes + ':' + String(secs).padStart(2, '0');
                }
            }

            document.querySelectorAll('.related-duration').forEach(function (el) {
                const raw = el.getAttribute('data-duration');
                const seconds = parseInt(raw, 10);
                el.textContent = (!isNaN(seconds) && seconds > 0)
                    ? formatDurationLabel(seconds)
                    : '0:00';
            });

            // --------- NEW: Compact number formatting for subs, likes, views ---------
            function formatCompactNumber(num) {
                if (isNaN(num)) return '0';
                if (num >= 1000000) {
                    return (num / 1000000).toFixed(1).replace(/\.0$/, '') + 'M';
                }
                if (num >= 1000) {
                    return (num / 1000).toFixed(1).replace(/\.0$/, '') + 'K';
                }
                return num.toString();
            }

            // Subscribers
            document.querySelectorAll('.channel-subs').forEach(function (el) {
                const raw = parseInt(el.dataset.subs, 10);
                if (!isNaN(raw) && raw > 0) {
                    el.textContent = formatCompactNumber(raw) + ' subscribers';
                } else {
                    el.textContent = '0 subscribers';
                }
            });

            // Video like count (main like button)
            document.querySelectorAll('.video-like-count').forEach(function (el) {
                const raw = parseInt(el.dataset.likes, 10);
                if (!isNaN(raw)) {
                    el.textContent = formatCompactNumber(raw);
                }
            });

            // View counts (main video + related videos)
            document.querySelectorAll('.view-count').forEach(function (el) {
                const raw = parseInt(el.dataset.views, 10);
                if (!isNaN(raw)) {
                    el.textContent = formatCompactNumber(raw);
                }
            });
            // ------------------------------------------------------------------------

            // ========== HIDE Subscribe + Like/Dislike + Save for roleId = 1 ==========
            const roleId = document.body.getAttribute('data-role');
            if (roleId === '1') {
                // hide subscribe
                document.querySelectorAll('form[action$="/user/subscriptions"]').forEach(function (form) {
                    form.style.display = 'none';
                });

                // hide like/dislike forms
                document.querySelectorAll('form[action$="/user/video-reaction"]').forEach(function (form) {
                    form.style.display = 'none';
                });

                // hide save form
                document.querySelectorAll('form[action$="/user/save-video"]').forEach(function (form) {
                    form.style.display = 'none';
                });
            }
            // ========================================================================
        });

        // Toggle replies visibility (Show/Hide replies)
        function toggleReplies(repliesId, button) {
            const repliesContainer = document.getElementById(repliesId);
            const replyCountSpan = button.querySelector('.reply-count');
            const total = button.dataset.count; // original count

            const isOpen = repliesContainer.classList.toggle('show');
            button.classList.toggle('expanded', isOpen);

            if (isOpen) {
                // Expanded state
                replyCountSpan.textContent = 'Hide replies';
            } else {
                // Collapsed state
                replyCountSpan.textContent =
                    total + (total === '1' ? ' reply' : ' replies');
            }
        }

        // Toggle reply form function
        function toggleReplyForm(formId) {
            const replyForm = document.getElementById(formId);
            if (replyForm) {
                if (replyForm.classList.contains('show')) {
                    replyForm.classList.remove('show');
                } else {
                    replyForm.classList.add('show');
                    const ta = replyForm.querySelector('textarea');
                    if (ta) ta.focus();
                }
            }
        }

        // dropdown: open/close
        function toggleCommentMenu(id, event) {
            event.stopPropagation();
            const menu = document.getElementById(id);
            if (!menu) return;
            const isOpen = menu.classList.contains('show');

            document.querySelectorAll('.comment-menu-dropdown').forEach(m =>
                m.classList.remove('show')
            );

            if (!isOpen) {
                menu.classList.add('show');
            }
        }

        // close menus when clicking elsewhere
        document.addEventListener('click', function () {
            document.querySelectorAll('.comment-menu-dropdown').forEach(m =>
                m.classList.remove('show')
            );
        });

        // enter / cancel edit mode
        function enterCommentEditMode(id) {
            const textDiv = document.getElementById('comment-text-' + id);
            const editDiv = document.getElementById('comment-edit-' + id);
            if (!textDiv || !editDiv) return;
            textDiv.style.display = 'none';
            editDiv.style.display = 'block';
            const ta = editDiv.querySelector('textarea');
            if (ta) {
                ta.style.height = 'auto';
                ta.style.height = Math.max(20, ta.scrollHeight) + 'px';
                ta.focus();
            }
        }

        function cancelCommentEdit(id) {
            const textDiv = document.getElementById('comment-text-' + id);
            const editDiv = document.getElementById('comment-edit-' + id);
            if (!textDiv || !editDiv) return;
            editDiv.style.display = 'none';
            textDiv.style.display = 'block';
        }

        // Auto-expand textareas
        document.querySelectorAll('textarea').forEach(textarea => {
            textarea.addEventListener('input', function () {
                this.style.height = 'auto';
                this.style.height = Math.max(20, this.scrollHeight) + 'px';
            });
        });
    </script>
</body>
</html>
