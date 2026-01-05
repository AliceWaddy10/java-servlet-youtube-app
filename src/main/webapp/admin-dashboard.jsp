<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YouTube Studio - Admin Dashboard</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
    
    <!-- Chart.js for Reports -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>

    <style>
        :root {
            --yt-spec-red: #ff0000;
            --yt-spec-brand-button-background: #cc0000;
            --yt-spec-text-primary: #0f0f0f;
            --yt-spec-text-secondary: #606060;
            --yt-spec-10-percent-layer: rgba(0, 0, 0, 0.05);
            --yt-spec-snackbar-background: #0f0f0f;
            --yt-spec-static-brand-white: #fff;
            --yt-spec-filled-button-focus-overlay: rgba(0, 0, 0, 0.1);
            --yt-spec-call-to-action: #065fd4;
            --yt-spec-brand-background-solid: #fff;
            --yt-spec-general-background-a: #f9f9f9;
            --yt-spec-general-background-b: #f1f1f1;
            --sidebar-width: 240px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Roboto', Arial, sans-serif;
            background-color: var(--yt-spec-general-background-a);
            color: var(--yt-spec-text-primary);
        }

        /* YouTube Studio Topbar */
        .topbar {
            background-color: var(--yt-spec-brand-background-solid);
            height: 56px;
            border-bottom: 1px solid #e5e5e5;
            display: flex;
            align-items: center;
            padding: 0 16px;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 2000;
        }

        .topbar .logo-section {
            display: flex;
            align-items: center;
            gap: 24px;
            width: var(--sidebar-width);
        }

        .topbar .hamburger {
            cursor: pointer;
            padding: 8px;
            border-radius: 50%;
            transition: background-color 0.2s;
        }

        .topbar .hamburger:hover {
            background-color: var(--yt-spec-10-percent-layer);
        }

        .topbar .logo {
            display: flex;
            align-items: center;
            gap: 4px;
            text-decoration: none;
        }

        .topbar .logo i {
            font-size: 32px;
            color: var(--yt-spec-red);
        }

        .topbar .logo span {
            font-size: 16px;
            color: var(--yt-spec-text-primary);
            font-weight: 500;
        }

        .topbar .search-container {
            flex: 1;
            max-width: 640px;
            margin: 0 40px;
        }

        .topbar .search-box {
            display: flex;
            align-items: center;
            border: 1px solid #ccc;
            border-radius: 2px;
            overflow: hidden;
        }

        .topbar .search-box input {
            flex: 1;
            border: none;
            padding: 8px 12px;
            font-size: 14px;
            outline: none;
        }

        .topbar .search-box button {
            background: #f8f8f8;
            border: none;
            border-left: 1px solid #d3d3d3;
            padding: 8px 20px;
            cursor: pointer;
        }

        .topbar .search-box button:hover {
            background: #f0f0f0;
        }

        .topbar .right-icons {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .topbar .icon-btn {
            padding: 8px;
            border-radius: 50%;
            cursor: pointer;
            transition: background-color 0.2s;
            background: transparent;
            border: none;
        }

        .topbar .icon-btn:hover {
            background-color: var(--yt-spec-10-percent-layer);
        }

        .topbar .user-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--yt-spec-red);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 500;
            cursor: pointer;
            text-transform: uppercase;
        }

        /* Sidebar */
        .sidebar {
            position: fixed;
            left: 0;
            top: 56px;
            width: var(--sidebar-width);
            height: calc(100vh - 56px);
            background-color: var(--yt-spec-brand-background-solid);
            overflow-y: auto;
            padding: 12px 0;
            z-index: 1000;
        }

        .sidebar::-webkit-scrollbar {
            width: 8px;
        }

        .sidebar::-webkit-scrollbar-thumb {
            background: #909090;
            border-radius: 4px;
        }

        .sidebar .nav-item {
            list-style: none;
        }

        .sidebar .nav-link {
            display: flex;
            align-items: center;
            padding: 10px 24px;
            color: var(--yt-spec-text-primary);
            text-decoration: none;
            font-size: 14px;
            font-weight: 400;
            transition: background-color 0.2s;
        }

        .sidebar .nav-link:hover {
            background-color: var(--yt-spec-10-percent-layer);
        }

        .sidebar .nav-link.active {
            background-color: var(--yt-spec-10-percent-layer);
            font-weight: 500;
        }

        .sidebar .nav-link i {
            width: 24px;
            margin-right: 24px;
            font-size: 20px;
        }

        .sidebar-divider {
            border: none;
            border-top: 1px solid #e5e5e5;
            margin: 12px 0;
        }

        /* Main Content */
        .main-content {
            margin-left: var(--sidebar-width);
            margin-top: 56px;
            padding: 24px;
            min-height: calc(100vh - 56px);
        }

        /* Page Header */
        .page-header {
            margin-bottom: 24px;
        }

        .page-header h1 {
            font-size: 24px;
            font-weight: 400;
            color: var(--yt-spec-text-primary);
            margin-bottom: 4px;
        }

        .page-header .subtitle {
            font-size: 13px;
            color: var(--yt-spec-text-secondary);
        }

        /* Stats Cards */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .stat-card {
            background: white;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            padding: 16px;
            transition: box-shadow 0.2s;
        }

        .stat-card:hover {
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .stat-card .stat-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .stat-card .stat-label {
            font-size: 13px;
            color: var(--yt-spec-text-secondary);
            font-weight: 400;
        }

        .stat-card .stat-value {
            font-size: 28px;
            font-weight: 400;
            color: var(--yt-spec-text-primary);
            margin-bottom: 4px;
        }

        .stat-card .stat-change {
            font-size: 12px;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .stat-card .stat-change.positive {
            color: #0d9048;
        }

        .stat-card .stat-change.negative {
            color: #d32f2f;
        }

        /* Chart Container */
        .chart-container {
            background: white;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 24px;
        }

        .chart-container h3 {
            font-size: 16px;
            font-weight: 500;
            color: var(--yt-spec-text-primary);
            margin-bottom: 16px;
        }

        .chart-wrapper {
            position: relative;
            height: 300px;
        }

        /* Filter Section */
        .filter-section {
            background: white;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            padding: 16px 20px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .filter-section select {
            padding: 8px 32px 8px 12px;
            border: 1px solid #ccc;
            border-radius: 2px;
            font-size: 14px;
            background: white;
            cursor: pointer;
        }

        .filter-section select:focus {
            outline: none;
            border-color: var(--yt-spec-call-to-action);
        }

        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
                transition: transform 0.3s;
            }

            .sidebar.active {
                transform: translateX(0);
            }

            .main-content {
                margin-left: 0;
            }

            .topbar .logo-section {
                width: auto;
            }

            .topbar .search-container {
                display: none;
            }
        }
    </style>
</head>
<body>

<%-- 
     Stat-card counts
     userCount    = total users  (users list length)
     videoCount   = total videos (videos list length)
     channelCount = total channels (channels list length)
--%>
<c:set var="userCount"    value="${empty users ? 0 : fn:length(users)}" />
<c:set var="videoCount"   value="${empty videos ? 0 : fn:length(videos)}" />
<c:set var="channelCount" value="${empty channels ? 0 : fn:length(channels)}" />

<!-- Topbar -->
<jsp:include page="admin-header.jsp"></jsp:include>

<!-- Sidebar -->
<jsp:include page="admin-sidebar.jsp"></jsp:include>

<!-- Main Content -->
<div class="main-content">
    <!-- Page Header -->
    <div class="page-header">
        <h1>Channel Dashboard</h1>
        <p class="subtitle">Latest channel performance overview</p>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-info" role="alert">
            ${msg}
        </div>
    </c:if>

    <!-- Filter Section -->
    <div class="filter-section">
        <span style="font-size: 14px; color: var(--yt-spec-text-secondary);">Period:</span>
        <select id="periodFilter" onchange="updateCharts()">
            <option value="7" selected>Last 7 days</option>
            <option value="28" >Last 28 days</option>
            <option value="90">Last 90 days</option>
            <option value="365">Last 365 days</option>
        </select>
        <button class="btn-yt btn-yt-secondary" onclick="exportReport()">
            <i class="bi bi-download"></i> Export Report
        </button>
    </div>

    <!-- Stats Cards -->
    <div class="stats-row">
        <!-- Total Users stat-card -->
        <div class="stat-card" style="cursor: pointer;"
     onclick="window.location.href='${pageContext.request.contextPath}/admin/users'">
            <div class="stat-header">
                <span class="stat-label">Total Users</span>
                <i class="bi bi-people" style="color: var(--yt-spec-text-secondary);"></i>
            </div>
            <div class="stat-value">${userCount}</div>
            <div class="stat-change positive">
                <i class="bi bi-arrow-up"></i> 12.5% from last period
            </div>
        </div>

        <!-- Total Videos stat-card -->
       <div class="stat-card"
     style="cursor: pointer;"
     onclick="window.location.href='${pageContext.request.contextPath}/admin/videos'">
    <div class="stat-header">
        <span class="stat-label">Total Videos</span>
        <i class="bi bi-play-btn" style="color: var(--yt-spec-text-secondary);"></i>
    </div>
    <div class="stat-value">
        ${empty videoCount ? 0 : videoCount}
    </div>
    <div class="stat-change positive">
        <i class="bi bi-arrow-up"></i> 8.3% from last period
    </div>
</div>


        <!-- Total Channels stat-card -->
        <div class="stat-card" style="cursor: pointer;"
     onclick="window.location.href='${pageContext.request.contextPath}/admin/channel'">
            <div class="stat-header">
                <span class="stat-label">Total Channels</span>
                <i class="bi bi-collection-play" style="color: var(--yt-spec-text-secondary);"></i>
            </div>
            <div class="stat-value">${channelCount}</div>
            <div class="stat-change positive">
                <i class="bi bi-arrow-up"></i> 5.7% from last period
            </div>
        </div>
    </div>

    <!-- Analytics Reports Section -->
    <div class="chart-container">
        <h3>View Video &amp; Engagement channels</h3>
        <div class="chart-wrapper">
            <canvas id="viewsChart"></canvas>
        </div>
        <small class="text-muted">
            “Views” = videos uploaded per day, “Engagement” = channels created per day.
        </small>
    </div>

    <div class="row">
        <!-- Only User Growth chart -->
        <div class="col-md-12">
            <div class="chart-container">
                <h3>User Growth</h3>
                <div class="chart-wrapper" style="height: 250px;">
                    <canvas id="userGrowthChart"></canvas>
                </div>
            </div>
        </div>
    </div>

</div><!-- /.main-content -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Toggle Sidebar
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar) {
            sidebar.classList.toggle('active');
        }
    }

    // ======== Dynamic data from servlet (last 28 days) ========
    const chartLabels28   = [${chartLabels28}];       // e.g. ["Nov 10","Nov 11",...]
    const videoCounts28   = [${videoCounts28}];       // videos per day
    const channelCounts28 = [${channelCounts28}];     // channels per day
    const userCounts28    = [${userCounts28}];        // users per day

    // Keep master copies for slicing when the period changes
    const allLabels   = chartLabels28.slice();
    const allVideos   = videoCounts28.slice();
    const allChannels = channelCounts28.slice();
    const allUsers    = userCounts28.slice();

    // ============ CREATE CHARTS (initially with full data) ============
    const viewsCtx = document.getElementById('viewsChart').getContext('2d');
    const viewsChart = new Chart(viewsCtx, {
        type: 'line',
        data: {
            labels: allLabels,
            datasets: [{
                label: 'Videos',
                data: allVideos,
                borderColor: '#065fd4',
                backgroundColor: 'rgba(6, 95, 212, 0.1)',
                tension: 0.4,
                fill: true
            }, {
                label: 'Channels',
                data: allChannels,
                borderColor: '#ff0000',
                backgroundColor: 'rgba(255, 0, 0, 0.1)',
                tension: 0.4,
                fill: true
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: true,
                    position: 'top',
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        precision: 0
                    }
                }
            }
        }
    });

    const userGrowthCtx = document.getElementById('userGrowthChart').getContext('2d');
    const userGrowthChart = new Chart(userGrowthCtx, {
        type: 'line',
        data: {
            labels: allLabels,
            datasets: [{
                label: 'New Users',
                data: allUsers,
                borderColor: '#065fd4',
                backgroundColor: 'rgba(6, 95, 212, 0.1)',
                tension: 0.4,
                fill: true
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: true
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        precision: 0
                    }
                }
            }
        }
    });

    // ============ PERIOD FILTER LOGIC ============

    function applyPeriod(periodValue) {
        let n = parseInt(periodValue, 10);

        // default / invalid → show all available
        if (isNaN(n) || n <= 0) {
            n = allLabels.length;
        }

        // don't slice more than we have
        if (n > allLabels.length) {
            n = allLabels.length;
        }

        const startIndex = allLabels.length - n;

        const labels   = allLabels.slice(startIndex);
        const videos   = allVideos.slice(startIndex);
        const channels = allChannels.slice(startIndex);
        const users    = allUsers.slice(startIndex);

        // Update Views & Engagement chart
        viewsChart.data.labels = labels;
        viewsChart.data.datasets[0].data = videos;   // Videos
        viewsChart.data.datasets[1].data = channels; // Channels
        viewsChart.update();

        // Update User Growth chart
        userGrowthChart.data.labels = labels;
        userGrowthChart.data.datasets[0].data = users;
        userGrowthChart.update();
    }

    // Called by onchange="updateCharts()" on the <select>
    function updateCharts() {
        const period = document.getElementById('periodFilter').value;
        applyPeriod(period);
    }

    // Apply default period on page load (matches the "selected" option = 28)
    document.addEventListener('DOMContentLoaded', function () {
        const periodSelect = document.getElementById('periodFilter');
        if (periodSelect) {
            applyPeriod(periodSelect.value);
        } else {
            applyPeriod(allLabels.length);
        }
    });

    // Export Report Function
    function exportReport() {
        alert('Exporting report... This would generate a PDF/CSV in production');
    }
</script>
</body>
</html>
