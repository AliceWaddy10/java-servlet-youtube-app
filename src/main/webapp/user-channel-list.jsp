<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Channels - YouTube Studio</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <!-- Font Awesome (needed for sidebar icons) -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: #f9f9f9;
            color: #0f0f0f;
            font-family: 'Roboto', 'Arial', sans-serif;
            overflow-x: hidden;
        }

        /* ============ MAIN LAYOUT (header + sidebar + content) ============ */

        .main-container {
            display: flex;
            max-width: 1600px;
            margin: 0 auto;
        }

        .content {
            flex: 1;
            padding: 24px;
        }

        /* Sidebar (same style as home page) */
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

        /* Responsive: collapse sidebar text on medium screens */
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
            .main-container {
                margin: 0;
            }

            .sidebar {
                display: none; /* could be toggled with a button if you want */
            }

            .content {
                padding: 16px;
            }
        }

        /* ===== YouTube Studio Navbar styles (if used) ===== */
        .navbar-studio {
            background-color: #ffffff;
            border-bottom: 1px solid #e5e5e5;
            padding: 8px 16px;
            height: 64px;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);
        }

        .navbar-brand {
            color: #030303 !important;
            font-size: 18px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .navbar-brand:hover {
            color: #030303 !important;
        }

        .navbar-brand i {
            color: #ff0000;
        }

        .nav-link {
            color: #606060 !important;
            font-size: 14px;
            font-weight: 400;
            padding: 8px 16px !important;
            transition: all 0.2s ease;
        }

        .nav-link.active {
            color: #030303 !important;
            background-color: #f2f2f2;
            border-radius: 8px;
        }

        .nav-link:hover {
            color: #030303 !important;
            background-color: #f2f2f2;
            border-radius: 8px;
        }

        .btn-logout {
            background-color: transparent;
            border: 1px solid #ccc;
            color: #065fd4;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .btn-logout:hover {
            background-color: #def1ff;
            border-color: #065fd4;
            color: #065fd4;
        }

        .navbar-toggler {
            border-color: #ccc;
        }

        /* Page header inside content (if you want) */
        .page-header {
            padding: 8px 0 24px;
            border-bottom: 1px solid #e5e5e5;
            margin-bottom: 24px;
        }

        .page-header h2 {
            font-size: 24px;
            font-weight: 400;
            color: #030303;
            margin: 0;
        }

        .btn-create-channel {
            background-color: #48afc3;
            border: none;
            color: #ffffff;
            padding: 10px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .btn-create-channel:hover {
            background-color: #0d4fa8;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(6, 95, 212, 0.3);
        }

        /* Alert Messages */
        .alert-info-custom {
            background-color: #e7f3ff;
            color: #065fd4;
            border: 1px solid #c2e0ff;
            border-left: 4px solid #065fd4;
            border-radius: 8px;
            padding: 12px 16px;
            font-size: 14px;
        }

        .alert-warning-custom {
            background-color: #fff4e5;
            color: #8a5400;
            border: 1px solid #ffd699;
            border-left: 4px solid #f9ab00;
            border-radius: 8px;
            padding: 16px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .alert-warning-custom i {
            font-size: 24px;
        }

        /* Channel Cards Grid */
        .channels-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
            gap: 20px;
            margin-top: 24px;
        }

        .channel-card {
            background-color: #ffffff;
            border: 1px solid #e5e5e5;
            border-radius: 12px;
            padding: 20px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);
        }

        .channel-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
            border-color: #065fd4;
        }

        .channel-card.banned {
            opacity: 0.7;
            border-color: #d93025;
            background-color: #fff5f5;
        }

        .channel-card.banned::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, #d93025, #ea4335);
        }

        .channel-card-header {
            display: flex;
            align-items: flex-start;
            gap: 16px;
            margin-bottom: 16px;
        }

        .channel-avatar {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e5e5e5;
            flex-shrink: 0;
        }

        .channel-avatar-placeholder {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: 600;
            color: white;
            flex-shrink: 0;
            border: 2px solid #e5e5e5;
        }

        .channel-info {
            flex: 1;
            min-width: 0;
        }

        .channel-name {
            font-size: 16px;
            font-weight: 500;
            color: #030303;
            margin-bottom: 4px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .channel-name a {
            color: #065fd4;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .channel-name a:hover {
            color: #0d4fa8;
            text-decoration: underline;
        }

        .channel-name.banned-text {
            color: #606060;
        }

        .channel-meta {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 12px;
            color: #606060;
            flex-wrap: wrap;
        }

        .channel-meta-item {
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .channel-description {
            color: #606060;
            font-size: 13px;
            line-height: 1.5;
            margin-bottom: 16px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            min-height: 40px;
        }

        .channel-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 16px;
            border-top: 1px solid #e5e5e5;
        }

        .channel-status {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .status-badge {
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .status-badge.active {
            background-color: #e6f4ea;
            color: #137333;
            border: 1px solid #c6e9ce;
        }

        .status-badge.banned {
            background-color: #fce8e6;
            color: #c5221f;
            border: 1px solid #f6aea9;
        }

        .channel-actions {
            display: flex;
            gap: 8px;
        }

        .btn-action {
            padding: 6px 14px;
            font-size: 13px;
            border-radius: 18px;
            transition: all 0.2s ease;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-edit {
            background-color: transparent;
            border: 1px solid #ccc;
            color: #606060;
        }

        .btn-edit:hover {
            background-color: #f2f2f2;
            border-color: #909090;
            color: #030303;
        }

        .btn-delete {
            background-color: transparent;
            border: 1px solid #d93025;
            color: #d93025;
        }

        .btn-delete:hover {
            background-color: #fce8e6;
            border-color: #c5221f;
            color: #c5221f;
        }

        .btn-action.disabled {
            opacity: 0.4;
            pointer-events: none;
            cursor: not-allowed;
        }

        .btn-action.disabled:hover {
            background-color: transparent;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background-color: #ffffff;
            border-radius: 12px;
            border: 1px dashed #e5e5e5;
        }

        .empty-state-icon {
            width: 120px;
            height: 120px;
            margin: 0 auto 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            color: white;
        }

        .empty-state h4 {
            color: #030303;
            font-size: 20px;
            font-weight: 500;
            margin-bottom: 12px;
        }

        .empty-state p {
            color: #606060;
            font-size: 14px;
            margin-bottom: 24px;
        }

        /* Responsive tweaks for card/grid */
        @media (max-width: 768px) {
            .channels-grid {
                grid-template-columns: 1fr;
                gap: 16px;
            }

            .channel-card {
                padding: 16px;
            }
        }

        @media (max-width: 576px) {
            .channel-actions {
                flex-direction: column;
                width: 100%;
            }

            .btn-action {
                width: 100%;
                justify-content: center;
            }

            .channel-footer {
                flex-direction: column;
                gap: 12px;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>

<!-- User header (site-wide) -->
<jsp:include page="header.jsp"></jsp:include>

<!-- Main layout: sidebar + content -->
<div class="main-container">
    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Right content -->
    <div class="content">
        <div class="container-fluid py-2">

            <!-- Optional page header -->
            <div class="page-header d-flex justify-content-between align-items-center">
                <h2>My Channels</h2>
                <a href="${pageContext.request.contextPath}/user/channel?action=new"
                   class="btn-create-channel">
                    <i class="bi bi-plus-circle"></i> Create Channel
                </a>
            </div>

            <!-- Flash message -->
            <c:if test="${not empty msg}">
                <div class="alert-info-custom mb-4">
                    <i class="bi bi-info-circle me-2"></i>${msg}
                </div>
            </c:if>

            <!-- No channels message -->
            <c:if test="${empty channels}">
                <div class="empty-state">
                    <div class="empty-state-icon">
                        <i class="bi bi-collection"></i>
                    </div>
                    <h4>No channels yet</h4>
                    <p>You don't have any channels yet. Click <strong>Create Channel</strong> to start your journey.</p>
                    <a href="${pageContext.request.contextPath}/user/channel?action=new"
                       class="btn-create-channel">
                        <i class="bi bi-plus-circle"></i> Create Your First Channel
                    </a>
                </div>
            </c:if>

            <!-- Channel Cards Grid -->
            <c:if test="${not empty channels}">
                <div class="channels-grid">
                    <c:forEach var="ch" items="${channels}" varStatus="st">
                        <div class="channel-card ${ch.ban ? 'banned' : ''}">

                            <!-- Channel Header -->
                            <div class="channel-card-header">
                                <!-- Channel Avatar -->
                                <c:choose>
                                    <c:when test="${ch.profile ne null}">
                                        <img src="${pageContext.request.contextPath}/channel/profile?id=${ch.id}"
                                             class="channel-avatar"
                                             alt="${ch.name}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="channel-avatar-placeholder">
                                            ${ch.name.substring(0, 1).toUpperCase()}
                                        </div>
                                    </c:otherwise>
                                </c:choose>

                                <!-- Channel Info -->
                                <div class="channel-info">
                                    <div class="channel-name ${ch.ban ? 'banned-text' : ''}">
                                        <c:choose>
                                            <c:when test="${ch.ban}">
                                                <span>${ch.name}</span>
                                                <i class="bi bi-exclamation-triangle-fill text-danger ms-1"
                                                   title="Banned by admin"></i>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="${pageContext.request.contextPath}/channel?id=${ch.id}">
                                                    ${ch.name}
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div class="channel-meta">
                                        <span class="channel-meta-item">
                                            <i class="bi bi-calendar3"></i>
                                            ${ch.createdAt}
                                        </span>
                                    </div>
                                </div>
                            </div>

                            <!-- Channel Description -->
                            <div class="channel-description">
                                <c:choose>
                                    <c:when test="${not empty ch.description}">
                                        ${ch.description}
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #909090;">No description provided</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <!-- Channel Footer -->
                            <div class="channel-footer">
                                <!-- Status Badge -->
                                <div class="channel-status">
                                    <c:choose>
                                        <c:when test="${ch.ban}">
                                            <span class="status-badge banned">
                                                <i class="bi bi-slash-circle"></i> Banned
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge active">
                                                <i class="bi bi-check-circle"></i> Active
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <!-- Action Buttons -->
                                <div class="channel-actions">
                                    <a href="${pageContext.request.contextPath}/user/channel?action=edit&id=${ch.id}"
                                       class="btn-action btn-edit action-btn ${ch.ban ? 'disabled' : ''}"
                                       data-banned="${ch.ban}"
                                       title="${ch.ban ? 'This channel is banned by admin' : 'Edit channel'}">
                                        <i class="bi bi-pencil"></i> Edit
                                    </a>

                                    <a href="${pageContext.request.contextPath}/user/channel?action=delete&id=${ch.id}"
                                       class="btn-action btn-delete action-btn ${ch.ban ? 'disabled' : ''}"
                                       data-banned="${ch.ban}"
                                       title="${ch.ban ? 'This channel is banned by admin' : 'Delete channel'}">
                                        <i class="bi bi-trash"></i> Delete
                                    </a>
                                </div>
                            </div>

                        </div>
                    </c:forEach>
                </div>
            </c:if>
        </div>
    </div>
</div>

<!-- Disable Edit/Delete when banned + card animation -->
<script>
    document.addEventListener("DOMContentLoaded", function() {
        const buttons = document.querySelectorAll(".action-btn");

        buttons.forEach(btn => {
            if (btn.dataset.banned === "true") {
                btn.classList.add("disabled");
                btn.style.pointerEvents = "none";
                btn.style.opacity = "0.4";
                btn.title = "This channel is banned by admin";
            }
        });

        // Smooth card animations on load
        const cards = document.querySelectorAll('.channel-card');
        cards.forEach((card, index) => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(20px)';

            setTimeout(() => {
                card.style.transition = 'all 0.5s ease';
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, index * 100);
        });
    });
</script>

</body>
</html>
