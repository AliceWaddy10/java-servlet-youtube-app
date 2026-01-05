<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${channel.name} - Channel Content</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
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

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: var(--yt-bg);
            color: var(--yt-text);
            font-family: 'Roboto', Arial, sans-serif;
        }

        /* Top Navbar */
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

        /* Sidebar */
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

        /* Main Content */
        .main-content {
            margin-left: var(--yt-sidebar-width);
            margin-top: 64px;
            padding: 24px 24px 24px 24px;
            min-height: calc(100vh - 64px);
        }

        .content-header {
            margin-bottom: 24px;
        }

        .content-title {
            font-size: 20px;
            font-weight: 400;
            color: var(--yt-text);
            margin-bottom: 24px;
        }

        /* Tabs */
        .content-tabs {
            display: flex;
            gap: 32px;
            border-bottom: 1px solid var(--yt-border);
            margin-bottom: 24px;
        }

        .tab-item {
            padding: 12px 0;
            color: var(--yt-text-secondary);
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            border-bottom: 3px solid transparent;
            transition: all 0.2s;
            white-space: nowrap;
        }

        .tab-item:hover {
            color: var(--yt-text);
        }

        .tab-item.active {
            color: var(--yt-text);
            border-bottom-color: var(--yt-text);
        }

        /* Filter Section */
        .filter-section {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 16px;
        }

        .filter-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border: 1px solid var(--yt-border);
            border-radius: 2px;
            background: transparent;
            cursor: pointer;
            font-size: 14px;
            color: var(--yt-text-secondary);
        }

        .filter-btn:hover {
            background-color: var(--yt-hover);
        }

        #filterInput {
            max-width: 260px;
            display: none;
        }

        .upload-btn {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 16px;
            background-color: #065fd4;
            color: white;
            border: none;
            border-radius: 2px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            margin-left: auto;
            text-decoration: none;
        }

        .upload-btn:hover {
            background-color: #0556c4;
        }

        /* Video List Table */
        .video-list-table {
            background-color: var(--yt-white);
            border-radius: 8px;
            overflow: hidden;
        }

        .video-list-table table {
            width: 100%;
            border-collapse: collapse;
        }

        .video-list-table thead {
            background-color: var(--yt-bg);
            border-bottom: 1px solid var(--yt-border);
        }

        .video-list-table th {
            padding: 12px 16px;
            text-align: left;
            font-size: 12px;
            font-weight: 500;
            color: var(--yt-text-secondary);
            text-transform: uppercase;
        }

        .video-list-table td {
            padding: 16px;
            border-bottom: 1px solid var(--yt-border);
            font-size: 14px;
            vertical-align: top;
        }

        .video-list-table tr:hover {
            background-color: var(--yt-bg);
        }

        .video-thumbnail-cell {
            display: flex;
            align-items: start;
            gap: 16px;
        }

        .video-thumbnail {
            width: 120px;
            height: 68px;
            object-fit: cover;
            border-radius: 4px;
            flex-shrink: 0;
        }

        .video-details {
            flex: 1;
            min-width: 0;
        }

        .video-title {
            font-size: 14px;
            font-weight: 400;
            color: var(--yt-text);
            margin-bottom: 4px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .video-description {
            font-size: 12px;
            color: var(--yt-text-secondary);
        }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 8px;
            border-radius: 2px;
            font-size: 12px;
            font-weight: 500;
        }

        .badge-visible {
            background-color: #e8f5e9;
            color: #1e8e3e;
        }

        .badge-hidden {
            background-color: #f1f3f4;
            color: var(--yt-text-secondary);
        }

        .badge-danger {
            background-color: #fce8e6;
            color: #d93025;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .action-btn {
            padding: 6px 12px;
            border: 1px solid var(--yt-border);
            border-radius: 2px;
            background: transparent;
            color: #065fd4;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
            display: inline-block;
        }

        .action-btn:hover {
            background-color: var(--yt-hover);
        }

        .action-btn-danger {
            color: #d93025;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 64px 24px;
            background-color: var(--yt-white);
            border-radius: 8px;
        }

        .empty-state i {
            font-size: 64px;
            color: var(--yt-text-secondary);
        }

        .empty-state h5 {
            font-size: 16px;
            font-weight: 400;
            color: var(--yt-text);
            margin-bottom: 8px;
        }

        .empty-state p {
            font-size: 14px;
            color: var(--yt-text-secondary);
            margin-bottom: 24px;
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

<!-- Main Content -->
<div class="main-content">
    <div class="content-header">
        <h1 class="content-title">Channel content</h1>

        <!-- Tabs -->
        <div class="content-tabs">
            <a href="#" class="tab-item active">Videos</a>
        </div>
    </div>

    <!-- Filter and Upload -->
    <div class="filter-section">
        <button class="filter-btn" onclick="toggleFilterInput()">
            <i class="bi bi-funnel"></i>
            Filter
        </button>

        <input type="text"
               id="filterInput"
               class="form-control"
               placeholder="Filter by title or description"
               oninput="applyFilter()">

        <c:if test="${not empty videos}">
            <span style="font-size: 14px; color: var(--yt-text-secondary);">
                ${videos.size()} video<c:if test="${videos.size() > 1}">s</c:if>
            </span>
        </c:if>
    </div>

    <!-- Channel Status Badge -->
    <c:if test="${channel.ban}">
        <div class="alert alert-danger mb-3">
            <i class="bi bi-exclamation-triangle-fill"></i>
            This channel is currently banned
        </div>
    </c:if>

    <!-- Video List -->
    <c:choose>
        <c:when test="${empty videos}">
            <div class="empty-state">
                <i class="bi bi-camera-video"></i>
                <h5>No videos uploaded yet</h5>
                <p>Start sharing your content with the world</p>
                <a href="${pageContext.request.contextPath}/video-form?channelId=${channel.id}"
                   class="upload-btn">
                    <i class="bi bi-camera-video"></i>
                    Upload Your First Video
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="video-list-table">
                <table>
                    <thead>
                    <tr>
                        <th>Video</th>
                        <th>Visibility</th>
                        <th>Restrictions</th>
                        <th>Date</th>
                        <th>Views</th>
                        <th>Actions</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="v" items="${videos}">
                        <tr>
                            <td>
                                <div class="video-thumbnail-cell">
                                    <img src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                         class="video-thumbnail"
                                         alt="${v.title}">
                                    <div class="video-details">
                                        <div class="video-title">${v.title}</div>
                                        <div class="video-description">
                                            <c:if test="${not empty v.description}">
                                                ${v.description}
                                            </c:if>
                                            <c:if test="${empty v.description}">
                                                Add description
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${v.status}">
                                        <span class="badge badge-visible">
                                            <i class="bi bi-globe"></i> Public
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-hidden">
                                            <i class="bi bi-lock"></i> Private
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:if test="${channel.ban}">
                                    <span class="badge badge-danger">
                                        <i class="bi bi-exclamation-triangle"></i> Banned
                                    </span>
                                </c:if>
                                <c:if test="${not channel.ban}">
                                    <span style="color: var(--yt-text-secondary); font-size: 13px;">None</span>
                                </c:if>
                            </td>
                            <td style="color: var(--yt-text-secondary); font-size: 13px;">
                                ${v.createdAt}
                            </td>
                            <td style="color: var(--yt-text-secondary); font-size: 13px;">
                                ${v.view}
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/video-form?id=${v.id}"
                                       class="action-btn">
                                        Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/video-delete?id=${v.id}"
                                       class="action-btn action-btn-danger"
                                       onclick="openDeleteModal(event, this.href);">
                                        Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        sidebar.classList.toggle('sidebar-open');
    }

    function toggleFilterInput() {
        const input = document.getElementById('filterInput');
        if (input.style.display === 'none' || input.style.display === '') {
            input.style.display = 'block';
            input.focus();
        } else {
            input.value = '';
            input.style.display = 'none';
            applyFilter();
        }
    }

    function applyFilter() {
        const input = document.getElementById('filterInput');
        const filter = input.value.toLowerCase();
        const rows = document.querySelectorAll('.video-list-table tbody tr');

        rows.forEach(row => {
            const titleEl = row.querySelector('.video-title');
            const descEl  = row.querySelector('.video-description');
            const title = titleEl ? titleEl.textContent.toLowerCase() : '';
            const desc  = descEl ? descEl.textContent.toLowerCase() : '';

            if (!filter || title.includes(filter) || desc.includes(filter)) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    let deleteUrl = null;
    let deleteModalInstance = null;

    function openDeleteModal(event, url) {
        event.preventDefault();
        deleteUrl = url;

        const modalEl = document.getElementById('deleteConfirmModal');
        deleteModalInstance = new bootstrap.Modal(modalEl);
        deleteModalInstance.show();
    }

    function confirmDelete() {
        if (deleteUrl) {
            window.location.href = deleteUrl;
        }
    }
    
    
</script>

<!-- Delete Confirmation Modal -->
<div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    Move video to Recently deleted?
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"
                        aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>This video will be moved to <strong>Recently deleted</strong>.</p>
                <p>You can recall it within <strong>30 days</strong>. After that, it will be permanently removed.</p>
                <p class="mb-0">Do you want to continue?</p>
            </div>
            <div class="modal-footer">
                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Cancel
                </button>
                <button type="button"
                        class="btn btn-danger"
                        onclick="confirmDelete();">
                    Delete
                </button>
            </div>
        </div>
    </div>
</div>

</body>
</html>
