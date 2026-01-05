<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Profile</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

    <!-- Layout CSS (same as admin-dashboard.jsp) -->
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

        /* Topbar */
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
            border: none;
            background: transparent;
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
            background: #fff;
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
            border-right: 1px solid #e5e5e5;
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

        .sidebar .nav-link span {
            margin-left: 24px;
        }

        .sidebar .nav-link:hover {
            background-color: var(--yt-spec-10-percent-layer);
        }

        .sidebar .nav-link.active {
            background-color: var(--yt-spec-10-percent-layer);
            font-weight: 500;
        }

        .sidebar .nav-link i {
            font-size: 20px;
            margin-right: 20px;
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

<!-- HEADER -->
<jsp:include page="admin-header.jsp"></jsp:include>

<!-- SIDEBAR -->
<jsp:include page="admin-sidebar.jsp"></jsp:include>

<c:set var="u" value="${adminUser}" />

<!-- Username without leading @ for input -->
<c:choose>
    <c:when test="${not empty u.username and fn:startsWith(u.username,'@')}">
        <c:set var="usernameHandle" value="${fn:substring(u.username,1,fn:length(u.username))}" />
    </c:when>
    <c:otherwise>
        <c:set var="usernameHandle" value="${u.username}" />
    </c:otherwise>
</c:choose>

<!-- MAIN CONTENT -->
<div class="main-content">
    <div class="container-fluid">

        <h3 class="mb-1">Admin Profile</h3>
        <p class="text-muted mb-3">Update your account information and channel identity.</p>
        <hr>

        <c:if test="${not empty msg}">
            <div class="alert alert-info">
                <c:out value="${msg}"/>
            </div>
        </c:if>

        <div class="row">
            <div class="col-lg-6 col-md-8">
                <form action="${pageContext.request.contextPath}/admin/profile"
                      method="post"
                      enctype="multipart/form-data"
                      class="mt-3">

                    <div class="mb-3">
                        <label class="form-label">First Name</label>
                        <input type="text"
                               name="firstName"
                               class="form-control"
                               value="${u.firstName}"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Last Name</label>
                        <input type="text"
                               name="lastName"
                               class="form-control"
                               value="${u.lastName}"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Username (Channel Handle)</label>
                        <div class="input-group">
                            <span class="input-group-text">@</span>
                            <input type="text"
                                   name="username"
                                   class="form-control"
                                   value="${usernameHandle}"
                                   pattern="[a-zA-Z0-9_-]+"
                                   title="Only letters, numbers, underscores and hyphens allowed"
                                   required>
                        </div>
                        <div class="form-text">
                            Public handle, used in URL (youtube.com/@yourchannel)
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email"
                               name="email"
                               class="form-control"
                               value="${u.email}"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">New Password (optional)</label>
                        <input type="password"
                               name="password"
                               class="form-control"
                               placeholder="Leave empty to keep current password">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Confirm New Password</label>
                        <input type="password"
                               name="confirmPassword"
                               class="form-control"
                               placeholder="Repeat new password">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Profile Picture (optional)</label>
                        <input type="file"
                               name="profile"
                               class="form-control"
                               accept="image/*">
                        <div class="form-text">
                            Upload a new image to replace the current profile picture (max 2MB).
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary">Save Changes</button>
                    <a href="${pageContext.request.contextPath}/admin" class="btn btn-secondary ms-2">
                        Back to Dashboard
                    </a>
                </form>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar) {
            sidebar.classList.toggle('active');
        }
    }
</script>
</body>
</html>
