<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${channel.name} - Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        :root {
            --yt-red: #ff0000;
            --yt-bg: #f9f9f9;
            --yt-white: #ffffff;
            --yt-border: #e5e5e5;
            --yt-text: #0f0f0f;
            --yt-text-secondary: #606060;
            --yt-hover: #f2f2f2;
            --yt-sidebar-width: 240px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background-color: var(--yt-bg);
            color: var(--yt-text);
            font-family: 'Roboto', Arial, sans-serif;
        }

        .top-navbar {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            height: 64px;
            background-color: var(--yt-white);
            border-bottom: 1px solid var(--yt-border);
            display: flex;
            align-items: center;
            padding: 0 24px;
            z-index: 1000;
            gap: 24px;
        }

        .studio-logo {
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            font-size: 18px;
            font-weight: 500;
            color: var(--yt-text);
        }

        .studio-logo i {
            color: var(--yt-red);
            font-size: 32px;
        }

        .search-container {
            flex: 1;
            max-width: 600px;
        }

        .search-box {
            position: relative;
        }

        .search-box input {
            width: 100%;
            padding: 10px 16px 10px 48px;
            border: 1px solid var(--yt-border);
            border-radius: 24px;
            background-color: var(--yt-bg);
            font-size: 14px;
        }

        .search-box input:focus {
            outline: none;
            border-color: #1c62b9;
        }

        .search-box i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--yt-text-secondary);
        }

        .navbar-actions {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-left: auto;
        }

        .navbar-actions .icon-btn {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: none;
            background: transparent;
            cursor: pointer;
            color: var(--yt-text);
        }

        .navbar-actions .icon-btn:hover {
            background-color: var(--yt-hover);
        }

        .create-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 0 16px;
            height: 36px;
            border-radius: 18px;
            border: 1px solid var(--yt-border);
            background: transparent;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            text-decoration: none;
        }

        .create-btn:hover {
            background-color: var(--yt-hover);
        }

        .profile-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            cursor: pointer;
        }

        .sidebar {
            position: fixed;
            top: 64px;
            left: 0;
            width: var(--yt-sidebar-width);
            height: calc(100vh - 64px);
            background-color: var(--yt-white);
            border-right: 1px solid var(--yt-border);
            overflow-y: auto;
            padding: 12px 0;
            z-index: 900;
        }

        .sidebar-channel {
            padding: 16px 24px;
            text-align: center;
            border-bottom: 1px solid var(--yt-border);
            margin-bottom: 12px;
        }

        .sidebar-channel-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin: 0 auto 12px;
            object-fit: cover;
        }

        .sidebar-channel-placeholder {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin: 0 auto 12px;
            background: linear-gradient(135deg, #ccc, #e0e0e0);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: #666;
        }

        .sidebar-channel-name {
            font-size: 14px;
            font-weight: 500;
            color: var(--yt-text);
        }

        .sidebar-channel-subtitle {
            font-size: 12px;
            color: var(--yt-text-secondary);
        }

        .sidebar-menu {
            list-style: none;
        }

        .sidebar-menu-item {
            display: flex;
            align-items: center;
            gap: 24px;
            padding: 12px 24px;
            color: var(--yt-text);
            text-decoration: none;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .sidebar-menu-item:hover {
            background-color: var(--yt-hover);
        }

        .sidebar-menu-item.active {
            background-color: var(--yt-hover);
            font-weight: 500;
        }

        .sidebar-menu-item i {
            font-size: 20px;
            width: 24px;
        }

        .main-content {
            margin-left: var(--yt-sidebar-width);
            margin-top: 64px;
            padding: 24px;
            min-height: calc(100vh - 64px);
        }

        .content-title {
            font-size: 20px;
            font-weight: 400;
            margin-bottom: 4px;
        }

        .content-subtitle {
            font-size: 14px;
            color: var(--yt-text-secondary);
            margin-bottom: 24px;
        }

        .stat-card {
            background-color: var(--yt-white);
            border-radius: 8px;
            padding: 16px 18px;
            border: 1px solid var(--yt-border);
            height: 100%;
        }

        .stat-label {
            font-size: 13px;
            color: var(--yt-text-secondary);
            margin-bottom: 4px;
        }

        .stat-value {
            font-size: 24px;
            font-weight: 500;
            margin-bottom: 4px;
        }

        .stat-extra {
            font-size: 12px;
            color: var(--yt-text-secondary);
        }

        .chart-card {
            background-color: var(--yt-white);
            border-radius: 8px;
            padding: 16px 18px 24px 18px;
            border: 1px solid var(--yt-border);
        }

        .chart-title {
            font-size: 16px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        /* Notification dropdown */
        #notifPanel {
            max-height: 400px;
            overflow-y: auto;
        }

        @media (max-width: 1024px) {
            .sidebar {
                width: 72px;
            }

            .main-content {
                margin-left: 72px;
            }

            .sidebar-channel,
            .sidebar-menu-item span {
                display: none;
            }

            .sidebar-menu-item {
                justify-content: center;
                padding: 12px;
            }
        }

        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .sidebar.sidebar-open {
                transform: translateX(0);
                transition: transform .3s ease;
            }

            .main-content {
                margin-left: 0;
            }

            .search-container {
                display: none;
            }
        }
    </style>
</head>
<body>

<!-- Top Navbar -->
<jsp:include page="studio-header.jsp" />

<!-- Sidebar -->
<jsp:include page="studio-sidebar.jsp" />

<!-- ===== BANNED MODAL (always in DOM, but only auto-shown if channelBanned == true) ===== -->
<div class="modal fade" id="channelBannedModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    Channel Banned
                </h5>
            </div>
            <div class="modal-body">
                <p>Your channel <strong>${channel.name}</strong> has been banned by an administrator.</p>
                <p class="mb-0">You cannot access the dashboard or upload content until the ban is removed.</p>
            </div>
            <div class="modal-footer">
                <a href="${pageContext.request.contextPath}/user/channel" class="btn btn-secondary">
                    Back to Channel List
                </a>
                <button type="button" class="btn btn-danger" data-bs-dismiss="modal">
                    OK
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Main Content: ONLY when channel is NOT banned -->
<c:if test="${not channelBanned}">
    <div class="main-content">
        <div class="mb-3">
            <h1 class="content-title">Dashboard</h1>
            <div class="content-subtitle">
                Overview for <strong>${channel.name}</strong>
            </div>
        </div>

        <!-- Stat Cards Row -->
        <div class="row g-3 mb-4">
            <div class="col-md-3 col-sm-6">
                <div class="stat-card">
                    <div class="stat-label">Subscribers</div>
                    <div class="stat-value">
                        <c:out value="${subscriberCount}" />
                    </div>
                    <div class="stat-extra">Total subscribers</div>
                </div>
            </div>

            <div class="col-md-3 col-sm-6">
                <div class="stat-card">
                    <div class="stat-label">Videos</div>
                    <div class="stat-value">
                        <c:out value="${videoCount}" />
                    </div>
                    <div class="stat-extra">
                        <c:out value="${publicVideos}" /> public ·
                        <c:out value="${privateVideos}" /> private
                    </div>
                </div>
            </div>

            <!-- Channel status card (JS-DRIVEN) -->
            <div class="col-md-3 col-sm-6">
                <div class="stat-card">
                    <div class="stat-label">Channel status</div>
                    <!-- We pass the flags from backend to JS via data-* -->
                    <div class="stat-value"
                         id="channelStatusValue"
                         data-banned="${channel.ban}"
                         data-deactivated="${channel.deactivate}">
                        <!-- JS will fill this -->
                    </div>
                    <div class="stat-extra" id="channelStatusExtra">
                        <!-- JS will fill this -->
                    </div>
                </div>
            </div>

            <div class="col-md-3 col-sm-6">
                <div class="stat-card">
                    <div class="stat-label">Views</div>
                    <div class="stat-value">
                        <c:out value="${totalViews}" />
                    </div>
                    <div class="stat-extra">Total views on all videos</div>
                </div>
            </div>
        </div>

        <!-- Chart Row -->
        <div class="row g-3">
            <div class="col-lg-8">
                <div class="chart-card">
                    <div class="chart-title">Subscribers vs Videos vs Views</div>
                    <div style="font-size: 12px; color: var(--yt-text-secondary); margin-bottom: 8px;">
                        Simple comparison of your main metrics.
                    </div>
                    <canvas id="summaryChart" height="120"></canvas>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="chart-card">
                    <div class="chart-title">Quick tips</div>
                    <ul style="font-size: 13px; color: var(--yt-text-secondary); padding-left: 18px;">
                        <li>Upload consistently to grow subscribers.</li>
                        <li>Use engaging thumbnails and titles.</li>
                        <li>Promote your videos on social media.</li>
                        <li>Manage your videos in
                            <a href="${pageContext.request.contextPath}/user/channel">Channel content</a>.
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</c:if>

<script>
    // === NOTIFICATION BADGE HANDLING ===
    function updateNotifBadge(unreadCount) {
        const badge = document.getElementById('notifBadge');
        if (!badge) return;

        if (unreadCount > 0) {
            badge.textContent = unreadCount;
            badge.dataset.unread = String(unreadCount);
            badge.classList.remove('d-none');
        } else {
            badge.textContent = '';
            badge.dataset.unread = '0';
            badge.classList.add('d-none');
        }
    }

    // Initialize badge from data-unread set in JSP
    (function () {
        const badge = document.getElementById('notifBadge');
        if (!badge) return;

        const initialUnread = Number(badge.getAttribute('data-unread') || '0');
        updateNotifBadge(initialUnread);
    })();

    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar) {
            sidebar.classList.toggle('sidebar-open');
        }
    }

    function toggleNotifPanel() {
        const panel = document.getElementById('notifPanel');
        if (panel) {
            panel.classList.toggle('d-none');

            // When we open the panel, consider notifications as read
            if (!panel.classList.contains('d-none')) {
                // TODO: call backend (AJAX) to mark as read if needed
                updateNotifBadge(0);
            }
        }
    }

    // Close notification panel when clicking outside
    document.addEventListener('click', function (e) {
        const panel = document.getElementById('notifPanel');
        const bell = document.getElementById('notifBellBtn');
        if (!panel || !bell) return;

        const isClickInsidePanel = panel.contains(e.target);
        const isClickOnBell      = bell.contains(e.target);

        if (!isClickInsidePanel && !isClickOnBell && !panel.classList.contains('d-none')) {
            panel.classList.add('d-none');
        }
    });

    // ===== CHANNEL STATUS: JS decides Active / Deactivated / Banned =====
    (function () {
        const statusEl = document.getElementById('channelStatusValue');
        const extraEl  = document.getElementById('channelStatusExtra');
        if (!statusEl || !extraEl) return;

        const isBanned      = (statusEl.getAttribute('data-banned') === 'true');
        const isDeactivated = (statusEl.getAttribute('data-deactivated') === 'true');

        if (isBanned) {
            statusEl.innerHTML =
                '<span class="text-danger">' +
                '<i class="bi bi-exclamation-triangle-fill"></i> Banned' +
                '</span>';
            extraEl.textContent = 'Your channel is banned. Content is not visible to viewers.';
        } else if (isDeactivated) {
            statusEl.innerHTML =
                '<span class="text-warning">' +
                '<i class="bi bi-pause-circle-fill"></i> Deactivated' +
                '</span>';
            extraEl.textContent = 'Your channel is deactivated and not visible to other users.';
        } else {
            statusEl.innerHTML =
                '<span class="text-success">' +
                '<i class="bi bi-check-circle-fill"></i> Active' +
                '</span>';
            extraEl.textContent = 'Your channel is in good standing.';
        }
    })();

    // ===== CHART SETUP (only if dashboard is rendered) =====
    (function () {
        const canvas = document.getElementById('summaryChart');
        if (!canvas) {
            // When channel is banned, main-content is not rendered, so no chart.
            return;
        }

        const subscriberCount = Number("${subscriberCount}");
        const videoCount      = Number("${videoCount}");
        const totalViews      = Number("${totalViews}");

        const ctx = canvas.getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: ['Subscribers', 'Videos', 'Views'],
                datasets: [{
                    label: 'Count',
                    data: [subscriberCount, videoCount, totalViews],
                    backgroundColor: ['#4285f4', '#34a853', '#fbbc05'],
                    borderColor: ['#3367d6', '#0f9d58', '#e2a500'],
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: false },
                    tooltip: { enabled: true }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: { precision: 0 }
                    }
                }
            }
        });
    })();

    // ===== SHOW BANNED MODAL IF CHANNEL IS BANNED =====
    document.addEventListener('DOMContentLoaded', function () {
        const isChannelBanned = "${channelBanned}" === "true";
        if (isChannelBanned) {
            const modalEl = document.getElementById('channelBannedModal');
            if (modalEl && window.bootstrap && bootstrap.Modal) {
                const modal = new bootstrap.Modal(modalEl, {
                    backdrop: 'static',
                    keyboard: false
                });
                modal.show();
            }
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
