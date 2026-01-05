<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recently deleted - ${channel.name}</title>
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
            margin-bottom: 4px;
        }

        .content-subtitle {
            font-size: 14px;
            color: var(--yt-text-secondary);
        }

        .video-list-table {
            background-color: var(--yt-white);
            border-radius: 8px;
            overflow: hidden;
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
        <h1 class="content-title">Recently deleted videos – ${channel.name}</h1>
        <div class="content-subtitle">
            Videos are kept for 30 days, then deleted permanently.
        </div>
    </div>

    <c:if test="${empty deletedVideos}">
        <div class="video-list-table">
            <div class="alert alert-info mb-0">
                No recently deleted videos.
            </div>
        </div>
    </c:if>

    <c:if test="${not empty deletedVideos}">
        <div class="video-list-table">
            <div class="card shadow-sm">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light">
                            <tr>
                                <th>Thumbnail</th>
                                <th>Title</th>
                                <th>Deleted at</th>
                                <th>Views</th>
                                <th>Duration</th>
                                <th>Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="v" items="${deletedVideos}">
                                <tr>
                                    <td>
                                        <c:if test="${v.thumbnail ne null}">
                                            <img src="${pageContext.request.contextPath}/thumbnail?id=${v.id}"
                                                 alt="thumb" width="120" height="80">
                                        </c:if>
                                    </td>
                                    <td>${v.title}</td>
                                    <td>
                                        <fmt:formatDate value="${v.deletedAt}" pattern="dd-MM-yyyy (hh:mm a)" />
                                    </td>
                                    <td>${v.view}</td>
                                    <td>${v.durationLabel}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/video-restore?id=${v.id}"
                                           class="btn btn-sm btn-success"
                                           onclick="return confirm('Restore this video?');">
                                            Restore
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        sidebar.classList.toggle('sidebar-open');
    }
    
    
</script>
</body>
</html>
