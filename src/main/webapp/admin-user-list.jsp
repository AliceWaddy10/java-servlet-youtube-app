<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Management - Admin</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.8.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">

    <!-- DataTables CSS -->
    <link rel="stylesheet"
          href="https://cdn.datatables.net/1.13.8/css/dataTables.bootstrap5.min.css"/>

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
            --sidebar-width:  230px;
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

        /* Topbar (same as dashboard / content) */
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

        /* Main content */
        .main-content {
            margin-left: var(--sidebar-width);
            margin-top: 56px;
            padding: 24px;
            min-height: calc(100vh - 56px);
        }

        /* Avatar in user table (initials circle) */
        .table-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--yt-spec-red);
            color: #fff;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: 500;
            font-size: 14px;
            text-transform: uppercase;
        }

        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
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
    <div class="container-fluid">

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>User Management</h2>
            <span class="text-muted">
                Total users:
                <strong>
                    <c:choose>
                        <c:when test="${empty users}">0</c:when>
                        <c:otherwise>${fn:length(users)}</c:otherwise>
                    </c:choose>
                </strong>
            </span>
        </div>

        <c:if test="${not empty msg}">
            <div class="alert alert-info" role="alert">
                ${msg}
            </div>
        </c:if>

        <c:if test="${empty users}">
            <div class="alert alert-warning" role="alert">
                No users found.
            </div>
        </c:if>

        <c:if test="${not empty users}">
            <div class="card shadow-sm">
                <div class="card-body">
                    <div class="table-responsive">
                        <table id="userTable" class="table table-hover align-middle user-table">
                            <thead class="table-light">
                            <tr>
                                <th>No.</th>
                                <th>Profile</th>
                                <th>First Name</th>
                                <th>Last Name</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Created At</th>
                                <th>Status</th>
                                <th style="width: 120px;">Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach varStatus="st" var="u" items="${users}">
                                <!-- Put roleId in data attribute -->
                                <tr data-role-id="${u.roleId}">
                                    <td>${st.count}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty u.profile}">
                                                <img
                                                    src="${pageContext.request.contextPath}/user/profile-image?id=${u.userId}"
                                                    alt="profile"
                                                    class="rounded-circle"
                                                    style="width:40px;height:40px;object-fit:cover;"/>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="table-avatar">
                                                    <c:choose>
                                                        <c:when test="${not empty u.firstName and not empty u.lastName}">
                                                            ${fn:substring(u.firstName,0,1)}${fn:substring(u.lastName,0,1)}
                                                        </c:when>
                                                        <c:when test="${not empty u.firstName}">
                                                            <c:set var="firstLen" value="${fn:length(u.firstName)}" />
                                                            <c:choose>
                                                                <c:when test="${firstLen >= 2}">
                                                                    ${fn:substring(u.firstName,0,2)}
                                                                </c:when>
                                                                <c:otherwise>
                                                                    ${fn:substring(u.firstName,0,1)}
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </c:when>
                                                        <c:otherwise>
                                                            U
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${u.firstName}</td>
                                    <td>${u.lastName}</td>
                                    <td>${u.email}</td>
                                    <td>${u.roleName}</td>
                                    <td>
                                        <fmt:formatDate value="${u.createAt}"
                                                        pattern="dd - MM - yyyy (hh:mm a)"/>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.deactivate}">
                                                <span class="badge bg-secondary">Deactivated</span>
                                            </c:when>
                                            <c:when test="${u.ban}">
                                                <span class="badge bg-danger">Banned</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success">Active</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/admin/users"
                                              class="d-inline">
                                            <input type="hidden" name="action" value="toggleBan"/>
                                            <input type="hidden" name="userId" value="${u.userId}"/>
                                            <input type="hidden" name="ban" value="${not u.ban}"/>

                                            <!-- Trigger Bootstrap modal instead of direct submit -->
                                            <button type="button"
                                                    class="btn btn-sm ${u.ban ? 'btn-success' : 'btn-danger'} ban-btn"
                                                    data-user-name="${u.firstName} ${u.lastName}"
                                                    onclick="openBanModal(this);">
                                                <c:choose>
                                                    <c:when test="${u.ban}">
                                                        <i class="bi bi-unlock"></i> Unban
                                                    </c:when>
                                                    <c:otherwise>
                                                        <i class="bi bi-lock"></i> Ban
                                                    </c:otherwise>
                                                </c:choose>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </c:if>

    </div>
</div>

<!-- Confirm Ban/Unban Modal -->
<div class="modal fade" id="banConfirmModal" tabindex="-1" aria-labelledby="banConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="banConfirmModalLabel">Confirm Action</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p id="banConfirmMessage">Are you sure you want to perform this action?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary" id="banConfirmBtn">Yes, continue</button>
            </div>
        </div>
    </div>
</div>

<!-- jQuery (required by DataTables) -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

<!-- DataTables JS -->
<script src="https://cdn.datatables.net/1.13.8/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.8/js/dataTables.bootstrap5.min.js"></script>

<script>
    // Sidebar toggle used by hamburger in admin-header.jsp
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar) {
            sidebar.classList.toggle('active');
        }
    }

    let formToSubmit = null;
    let banModal = null;

    // Open Bootstrap modal instead of native confirm()
    function openBanModal(button) {
        // Find the form for this button
        formToSubmit = button.closest('form');

        const banField = formToSubmit.querySelector('input[name="ban"]');
        const isBan = banField && banField.value === 'true';

        const userName = button.getAttribute('data-user-name') || 'this user';
        const message = isBan
            ? 'Are you sure you want to BAN ' + userName + '?'
            : 'Are you sure you want to UNBAN ' + userName + '?';

        document.getElementById('banConfirmMessage').textContent = message;

        const modalEl = document.getElementById('banConfirmModal');
        if (!banModal) {
            banModal = new bootstrap.Modal(modalEl);
        }
        banModal.show();
    }

    // Hide ban buttons when roleId = 1 (e.g. super admin)
    function hideBanForRole1() {
        const rows = document.querySelectorAll('#userTable tbody tr');
        rows.forEach(function (row) {
            const roleId = row.getAttribute('data-role-id');
            if (roleId === '1') {
                const banBtn = row.querySelector('.ban-btn');
                if (banBtn) {
                    banBtn.classList.add('d-none');
                }
            }
        });
    }

    // Handle click on confirm button + DataTable init
    document.addEventListener('DOMContentLoaded', function () {
        const confirmBtn = document.getElementById('banConfirmBtn');
        confirmBtn.addEventListener('click', function () {
            if (formToSubmit) {
                formToSubmit.submit();
            }
        });

        $('#userTable').DataTable({
            pageLength: 10,
            lengthMenu: [5, 10, 25, 50, 100],
            order: [[0, 'asc']],
            drawCallback: function () {
                // Ensure hiding works on pagination / search redraws
                hideBanForRole1();
            }
        });

        // Initial hide on first render
        hideBanForRole1();
    });
</script>
</body>
</html>
