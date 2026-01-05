<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Watch history</title>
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

        /* ===== Layout: sidebar + main ===== */
        .layout-wrapper {
            display: flex;
        }

        .sidebar-wrapper {
            flex: 0 0 240px;
        }

        .main-wrapper {
            flex: 1;
        }

        /* ===== Sidebar (same as before) ===== */
        .sidebar {
            background: #ffffff;
            color: #111111;
            min-height: 100vh;
            box-sizing: border-box;
            padding-top: 10px;
            border-right: 1px solid #e5e5e5;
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

        /* ===== History page layout ===== */
        .history-page {
            max-width: 1300px;
            margin: 24px auto;
            padding: 0 24px 32px;
            display: grid;
            grid-template-columns: minmax(0, 2.2fr) minmax(260px, 1fr);
            gap: 32px;
        }

        .history-left h1 {
            font-size: 26px;
            margin-bottom: 16px;
        }

        .chip-row {
            display: flex;
            gap: 8px;
            margin-bottom: 18px;
        }

        .chip {
            padding: 6px 14px;
            background-color: #f2f2f2;
            border-radius: 16px;
            font-size: 13px;
            cursor: pointer;
            white-space: nowrap;
        }

        .chip.active {
            background-color: #000;
            color: #fff;
        }

        .history-list-empty {
            padding: 24px 0;
            font-size: 14px;
            color: #606060;
        }

        .history-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid #e5e5e5;
        }

        .history-thumb-link {
            flex-shrink: 0;
            width: 200px;
            height: 112px;
            border-radius: 12px;
            overflow: hidden;
            background-color: #ddd;
        }

        .history-thumb-link img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .history-info {
            flex: 1;
        }

        .history-title {
            font-size: 16px;
            font-weight: 500;
            margin-bottom: 4px;
            color: #030303;
            text-decoration: none;
        }

        .history-title:hover {
            text-decoration: underline;
        }

        .history-meta-line {
            font-size: 13px;
            color: #606060;
            margin-bottom: 4px;
        }

        .history-channel {
            font-size: 13px;
            color: #606060;
        }

        .history-channel a {
            color: inherit;
            text-decoration: none;
        }

        .history-channel a:hover {
            text-decoration: underline;
        }

        .history-more {
            margin-left: 8px;
            flex-shrink: 0;
            position: relative; /* for menu positioning */
        }

        .history-more button.history-more-btn {
            border: none;
            background: none;
            cursor: pointer;
            padding: 4px;
            color: #606060;
        }

        .history-more i {
            font-size: 16px;
        }

        /* per-item menu */
        .history-more-menu {
            position: absolute;
            right: 0;
            top: 26px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            min-width: 180px;
            padding: 6px 0;
            display: none;
            z-index: 20;
        }

        .history-more-menu button {
            width: 100%;
            border: none;
            background: none;
            text-align: left;
            padding: 8px 14px;
            font-size: 14px;
            cursor: pointer;
            color: #111;
        }

        .history-more-menu button:hover {
            background: #f2f2f2;
        }

        /* Right column */
        .history-right {
            padding-top: 26px;
        }

        .history-right-block {
            margin-bottom: 24px;
        }

        .history-right-block h3 {
            font-size: 15px;
            margin-bottom: 8px;
        }

        .history-search-input {
            width: 100%;
            padding: 8px 10px;
            border-radius: 20px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .side-action-btn {
            width: 100%;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 12px;
            border-radius: 18px;
            border: none;
            background-color: #f2f2f2;
            cursor: pointer;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .side-action-btn i {
            width: 18px;
        }

        .history-right-subtitle {
            font-size: 13px;
            color: #606060;
            margin: 6px 0 4px;
        }

        /* message when filtering has no results */
        .history-no-results {
            padding: 24px 0;
            font-size: 14px;
            color: #606060;
            display: none;
        }

        /* ===== Simple custom modal ===== */
        .modal-backdrop-custom {
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.4);
            display: none;              /* hidden by default */
            align-items: center;
            justify-content: center;
            z-index: 9999;
        }

        .modal-content-custom {
            background: #fff;
            border-radius: 12px;
            padding: 20px 22px 16px;
            max-width: 420px;
            width: 100%;
            box-shadow: 0 4px 16px rgba(0,0,0,0.2);
        }

        .modal-content-custom h4 {
            margin-bottom: 10px;
            font-size: 18px;
        }

        .modal-content-custom p {
            font-size: 14px;
            color: #444;
            margin-bottom: 18px;
        }

        .modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 8px;
        }

        .btn-modal {
            border-radius: 18px;
            padding: 6px 14px;
            border: none;
            font-size: 14px;
            cursor: pointer;
        }

        .btn-modal-cancel {
            background: #e5e5e5;
            color: #111;
        }

        .btn-modal-confirm {
            background: #c00;
            color: #fff;
        }

        .modal-error-text {
            margin-top: 8px;
            font-size: 13px;
            color: #c00;
            display: none;
        }

        @media (max-width: 960px) {
            .history-page {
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
            <jsp:param name="activeSection" value="history" />
        </jsp:include>
    </div>

    <!-- Main content -->
    <div class="main-wrapper">
        <div class="history-page">
            <!-- LEFT: history list -->
            <div class="history-left">
                <h1>Watch history</h1>

                <div class="chip-row">
                    <div class="chip active">All</div>
                </div>

                <!-- if DB has no history at all -->
                <c:if test="${empty history}">
                    <div id="history-empty-db" class="history-list-empty">
                        You haven’t watched any videos yet.
                    </div>
                </c:if>

                <!-- list container (for JS filtering) -->
                <div id="history-list">
                    <c:forEach var="h" items="${history}">
                        <!-- data-video-id used by JS remove -->
                        <div class="history-item" data-video-id="${h.videoId}">
                            <!-- thumbnail + link -->
                            <a class="history-thumb-link"
                               href="${pageContext.request.contextPath}/watch?id=${h.videoId}">
                                <img src="${pageContext.request.contextPath}/thumbnail?id=${h.videoId}"
                                     alt="${h.videoTitle}">
                            </a>

                            <!-- info -->
                            <div class="history-info">
                                <a class="history-title"
                                   href="${pageContext.request.contextPath}/watch?id=${h.videoId}">
                                    ${h.videoTitle}
                                </a>

                                <div class="history-meta-line">
                                    ${h.timeAgo}
                                </div>

                                <div class="history-channel">
                                    <c:out value="${h.channelName}" />
                                </div>
                            </div>

                            <!-- more button + per-item menu -->
                            <div class="history-more">
                                <button type="button"
                                        class="history-more-btn"
                                        title="More actions">
                                    <i class="fa-solid fa-ellipsis-vertical"></i>
                                </button>
                                <div class="history-more-menu">
                                    <button type="button" class="history-remove-btn">
                                        Remove from watch history
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- shown when JS filter has no matches -->
                <div id="history-no-results" class="history-no-results">
                    No results match your search.
                </div>
            </div>

            <!-- RIGHT: actions panel -->
            <div class="history-right">
                <div class="history-right-block">
                    <h3>Search watch history</h3>
                    <input type="text"
                           id="history-search-input"
                           class="history-search-input"
                           placeholder="Search watch history">
                </div>

                <div class="history-right-block">
                    <!-- Clear all watch history -->
                    <form id="clear-history-form"
                          action="${pageContext.request.contextPath}/history"
                          method="post">
                        <input type="hidden" name="action" value="clear">
                        <!-- JS will handle this, so it's type="button" -->
                        <button type="button"
                                id="clear-history-btn"
                                class="side-action-btn">
                            <i class="fa-solid fa-trash"></i>
                            Clear all watch history
                        </button>
                    </form>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- ===== Custom modal for confirm clear ===== -->
<div id="clear-modal" class="modal-backdrop-custom">
    <div class="modal-content-custom">
        <h4>Clear watch history?</h4>
        <p>
            This will remove all items from your watch history. This action can’t be undone.
        </p>
        <div class="modal-actions">
            <button type="button"
                    id="clear-modal-cancel"
                    class="btn-modal btn-modal-cancel">
                Cancel
            </button>
            <button type="button"
                    id="clear-modal-confirm"
                    class="btn-modal btn-modal-confirm">
                Clear
            </button>
        </div>
        <div id="clear-modal-error" class="modal-error-text">
            Failed to clear history. Please try again.
        </div>
    </div>
</div>

<!-- ===== JavaScript ===== -->
<script>
    // Client-side filter
    (function () {
        var searchInput = document.getElementById('history-search-input');
        var listContainer = document.getElementById('history-list');
        var items = listContainer ? listContainer.getElementsByClassName('history-item') : [];
        var noResultsMsg = document.getElementById('history-no-results');

        function filterHistory() {
            if (!searchInput) return;
            var query = searchInput.value.toLowerCase().trim();

            if (!items || items.length === 0) {
                if (noResultsMsg) noResultsMsg.style.display = 'none';
                return;
            }

            var visibleCount = 0;

            for (var i = 0; i < items.length; i++) {
                var item = items[i];

                var titleEl = item.querySelector('.history-title');
                var channelEl = item.querySelector('.history-channel');

                var titleText = titleEl ? titleEl.textContent.toLowerCase() : '';
                var channelText = channelEl ? channelEl.textContent.toLowerCase() : '';

                var combined = titleText + ' ' + channelText;

                if (query === '' || combined.indexOf(query) !== -1) {
                    item.style.display = 'flex';
                    visibleCount++;
                } else {
                    item.style.display = 'none';
                }
            }

            if (noResultsMsg) {
                if (query !== '' && visibleCount === 0) {
                    noResultsMsg.style.display = 'block';
                } else {
                    noResultsMsg.style.display = 'none';
                }
            }
        }

        if (searchInput) {
            searchInput.addEventListener('input', filterHistory);
        }
    })();

    // Clear-all using modal + fetch
    (function () {
        var clearBtn = document.getElementById('clear-history-btn');
        if (!clearBtn) return;

        var listContainer = document.getElementById('history-list');
        var noResultsMsg = document.getElementById('history-no-results');
        var emptyDbMsg = document.getElementById('history-empty-db');
        var contextPath = '${pageContext.request.contextPath}';

        var modal = document.getElementById('clear-modal');
        var modalCancel = document.getElementById('clear-modal-cancel');
        var modalConfirm = document.getElementById('clear-modal-confirm');
        var modalError = document.getElementById('clear-modal-error');

        function openModal() {
            if (!modal) return;
            modal.style.display = 'flex';
            if (modalError) modalError.style.display = 'none';
        }

        function closeModal() {
            if (!modal) return;
            modal.style.display = 'none';
        }

        clearBtn.addEventListener('click', function () {
            openModal();
        });

        if (modalCancel) {
            modalCancel.addEventListener('click', function () {
                closeModal();
            });
        }

        if (modalConfirm) {
            modalConfirm.addEventListener('click', function () {
                // send POST via fetch
                fetch(contextPath + '/history', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded'
                    },
                    body: 'action=clear'
                }).then(function (res) {
                    if (!res.ok) {
                        throw new Error('Server error: ' + res.status);
                    }

                    // success -> clear UI
                    if (listContainer) {
                        listContainer.innerHTML = '';
                    }
                    if (noResultsMsg) {
                        noResultsMsg.style.display = 'none';
                    }

                    if (!emptyDbMsg) {
                        var left = document.querySelector('.history-left');
                        if (left) {
                            emptyDbMsg = document.createElement('div');
                            emptyDbMsg.id = 'history-empty-db';
                            emptyDbMsg.className = 'history-list-empty';
                            emptyDbMsg.textContent = 'You haven’t watched any videos yet.';
                            left.insertBefore(emptyDbMsg, document.getElementById('history-list'));
                        }
                    } else {
                        emptyDbMsg.style.display = 'block';
                    }

                    closeModal();
                }).catch(function (err) {
                    console.error('Clear history failed', err);
                    if (modalError) {
                        modalError.style.display = 'block';
                    }
                });
            });
        }

        // Optional: close modal when clicking outside content
        if (modal) {
            modal.addEventListener('click', function (e) {
                if (e.target === modal) {
                    closeModal();
                }
            });
        }
    })();

    // Per-item more menu & remove using JS
    (function () {
        var contextPath = '${pageContext.request.contextPath}';
        var listContainer = document.getElementById('history-list');
        var emptyDbMsg = document.getElementById('history-empty-db');
        var noResultsMsg = document.getElementById('history-no-results');

        if (!listContainer) return;

        var openMenu = null;

        // toggle menu for a given more button
        function toggleMenu(moreBtn) {
            var container = moreBtn.closest('.history-more');
            if (!container) return;
            var menu = container.querySelector('.history-more-menu');
            if (!menu) return;

            // close any other open menu
            if (openMenu && openMenu !== menu) {
                openMenu.style.display = 'none';
            }

            if (menu.style.display === 'block') {
                menu.style.display = 'none';
                openMenu = null;
            } else {
                menu.style.display = 'block';
                openMenu = menu;
            }
        }

        // Click handler for all items (event delegation)
        listContainer.addEventListener('click', function (e) {
            var target = e.target;

            // handle clicking the three-dot button (or its icon)
            var moreBtn = target.closest('.history-more-btn');
            if (moreBtn && listContainer.contains(moreBtn)) {
                e.stopPropagation();
                toggleMenu(moreBtn);
                return;
            }

            // handle remove button inside menu
            var removeBtn = target.closest('.history-remove-btn');
            if (removeBtn && listContainer.contains(removeBtn)) {
                e.stopPropagation();

                var item = removeBtn.closest('.history-item');
                if (!item) return;

                var videoId = item.getAttribute('data-video-id');
                if (!videoId) {
                    console.warn('No data-video-id on history-item');
                    return;
                }

                // optimistic UI – you could add your own mini-confirm dialog if wanted
                fetch(contextPath + '/history', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded'
                    },
                    body: 'action=remove&videoId=' + encodeURIComponent(videoId)
                }).then(function (res) {
                    if (!res.ok) {
                        throw new Error('Server error: ' + res.status);
                    }

                    // remove DOM node
                    item.parentNode.removeChild(item);

                    // close menu if open
                    if (openMenu) {
                        openMenu.style.display = 'none';
                        openMenu = null;
                    }

                    // if no history left, show "no history" message
                    var remainingItems = listContainer.getElementsByClassName('history-item');
                    if (remainingItems.length === 0) {
                        if (!emptyDbMsg) {
                            var left = document.querySelector('.history-left');
                            if (left) {
                                emptyDbMsg = document.createElement('div');
                                emptyDbMsg.id = 'history-empty-db';
                                emptyDbMsg.className = 'history-list-empty';
                                emptyDbMsg.textContent = 'You haven’t watched any videos yet.';
                                left.insertBefore(emptyDbMsg, listContainer);
                            }
                        } else {
                            emptyDbMsg.style.display = 'block';
                        }
                        if (noResultsMsg) {
                            noResultsMsg.style.display = 'none';
                        }
                    }
                }).catch(function (err) {
                    console.error('Remove history item failed', err);
                    // You could show a small inline error/toast here if you like
                });

                return;
            }
        });

        // Close any open menu when clicking outside
        document.addEventListener('click', function () {
            if (openMenu) {
                openMenu.style.display = 'none';
                openMenu = null;
            }
        });
    })();
</script>

</body>
</html>
