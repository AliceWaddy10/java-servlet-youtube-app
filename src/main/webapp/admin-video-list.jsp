<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YouTube Studio - Content</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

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

        /* Topbar (same as admin-dashboard.jsp) */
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

        /* Sidebar (same as admin-dashboard.jsp) */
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

        /* Main Content (same spacing as dashboard) */
        .main-content {
            margin-left: var(--sidebar-width);
            margin-top: 56px;
            padding: 24px;
            min-height: calc(100vh - 56px);
        }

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

        /* Table Container (video list) */
        .table-container {
            background: white;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            overflow: hidden;
        }

        .table-container .table-header {
            padding: 16px 20px;
            border-bottom: 1px solid #e5e5e5;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-container .table-header h3 {
            font-size: 16px;
            font-weight: 500;
            margin: 0;
        }

        table.video-table {
            width: 100%;
            border-collapse: collapse;
        }

        table.video-table thead th {
            background: #f9f9f9;
            padding: 12px 20px;
            text-align: left;
            font-size: 12px;
            font-weight: 500;
            color: var(--yt-spec-text-secondary);
            text-transform: uppercase;
            border-bottom: 1px solid #e5e5e5;
            white-space: nowrap;
        }

        table.video-table tbody td {
            padding: 12px 20px;
            font-size: 14px;
            border-bottom: 1px solid #f1f1f1;
            vertical-align: middle;
        }

        table.video-table tbody tr:hover {
            background: #f9f9f9;
        }

        .video-thumb {
            width: 120px;
            height: 68px;
            object-fit: cover;
            border-radius: 4px;
            background-color: #ddd;
        }

        .status-pill {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-pill.pub {
            background: #e6f4ea;
            color: #0d9048;
        }

        .status-pill.unpub {
            background: #fff3cd;
            color: #856404;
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

<!-- Topbar -->
<jsp:include page="admin-header.jsp"></jsp:include>

<!-- Sidebar -->
<jsp:include page="admin-sidebar.jsp"></jsp:include>

<div class="main-content">
    <div class="page-header mb-3">
        <h1>Content</h1>
        <p class="subtitle">All videos across the platform</p>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-info">${msg}</div>
    </c:if>

    <div class="table-container">
        <div class="table-header">
            <h3>Video List</h3>
            <span class="text-muted" style="font-size: 13px;">
                Total: <strong>${empty videos ? 0 : fn:length(videos)}</strong> videos
            </span>
        </div>

        <c:if test="${empty videos}">
            <div class="p-4 text-center text-muted">
                No videos found.
            </div>
        </c:if>

        <c:if test="${not empty videos}">
            <div class="table-responsive">
                <table class="video-table">
                    <thead>
                        <tr>
                            <th>Video</th>
                            <th>Title</th>
                            <th>Channel</th>
                            <th>Views</th>
                            <th>Status</th>
                            <th>Created At</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${videos}">
                        <tr>
                            <td>
                                <img class="video-thumb"
                                     src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                     alt="${fn:escapeXml(v.title)} thumbnail"
                                     onerror="this.style.display='none';" />
                            </td>
                            <td>
                                <div style="font-weight:500;">${v.title}</div>
                                <div style="font-size:12px;color:#606060;">
                                    
                                </div>
                            </td>
                            <td>${v.channelName}</td>
                            <td>${v.view}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${v.status}">
                                        <span class="status-pill pub">Public</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-pill unpub">Private</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <fmt:formatDate value="${v.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                            </td>
                            <td>
                                <a href="${pageContext.request.contextPath}/watch?id=${v.id}"
                                   class="btn btn-sm btn-outline-primary">
                                    <i class="bi bi-eye"></i>
                                </a>
                                <%-- place for delete / edit buttons if needed later --%>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Same toggle as dashboard – used by hamburger in admin-header.jsp
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar) {
            sidebar.classList.toggle('active');
        }
    }
</script>
</body>
</html>
