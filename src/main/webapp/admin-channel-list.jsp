<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Channel List</title>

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
            --sidebar-width: 230px;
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

        /* Topbar (same style as admin-dashboard.jsp) */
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

        /* Hide DataTables search box (we use global search in header) */
        div.dataTables_filter {
            display: none;
        }
    </style>
</head>
<body>

<!-- Topbar -->
<jsp:include page="admin-header.jsp"></jsp:include>

<!-- Sidebar -->
<jsp:include page="admin-sidebar.jsp"></jsp:include>

<!-- Main Content -->
<div class="main-content">
    <div class="container-fluid">

        <h2 class="mb-3">Channel List</h2>

        <!-- Flash message -->
        <c:if test="${not empty msg}">
            <div class="alert alert-info">${msg}</div>
        </c:if>

        <!-- No channels -->
        <c:if test="${empty channels}">
            <div class="alert alert-warning">
                No channels found.
            </div>
        </c:if>

        <!-- Channel table -->
        <c:if test="${not empty channels}">
            <div class="card shadow-sm">
                <div class="card-body">
                    <div class="table-responsive">
                        <table id="channelTable" class="table table-hover align-middle">
                            <thead class="table-light">
                            <tr>
                                <th>No.</th>
                                <th>Owner Name</th>
                                <th>Channel Name</th>
                                <th>Description</th>
                                <th>Created At</th>
                                <th>Status</th>
                                <th style="width: 130px;">Actions</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="cObj" items="${channels}" varStatus="v">
                                <tr>
                                    <td>${v.count}</td>
                                    <td>${cObj.ownerName}</td>
                                    <td>${cObj.name}</td>
                                    <td>${cObj.description}</td>
                                    <td>
                                        <span class="created-at"
                                              data-raw="${cObj.createdAt}">
                                            ${cObj.createdAt}
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${cObj.deactivate}">
                                                <span class="badge bg-secondary">Deactivated</span>
                                            </c:when>
                                            <c:when test="${cObj.ban}">
                                                <span class="badge bg-danger">Banned</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success">Active</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/admin"
                                              class="d-inline">
                                            <input type="hidden" name="action" value="toggleChannelBan"/>
                                            <input type="hidden" name="channelId" value="${cObj.id}"/>
                                            <input type="hidden" name="ban" value="${not cObj.ban}"/>

                                            <button type="submit"
                                                    class="btn btn-sm btn-ban-toggle ${cObj.ban ? 'btn-success' : 'btn-danger'}"
                                                    data-channel-name="${cObj.name}"
                                                    data-action="${cObj.ban ? 'unban' : 'ban'}">
                                                <c:choose>
                                                    <c:when test="${cObj.ban}">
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

<!-- Ban/Unban Confirm Modal -->
<div class="modal fade" id="banConfirmModal" tabindex="-1" aria-labelledby="banConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="banConfirmModalLabel">Confirm Action</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p id="banConfirmText">Are you sure?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-danger btn-sm" id="banConfirmOkBtn">Yes, continue</button>
            </div>
        </div>
    </div>
</div>

<!-- jQuery & DataTables & Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="https://cdn.datatables.net/1.13.8/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.8/js/dataTables.bootstrap5.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Sidebar toggle for hamburger in admin-header.jsp
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        if (sidebar) {
            sidebar.classList.toggle('active');
        }
    }

    // Format date to "dd - mm - yyyy (hh:mm AM/PM)"
    function formatDateTime(raw) {
        if (!raw) return '';

        let cleaned = raw.toString().trim();

        // Remove trailing ".0"
        if (cleaned.endsWith(".0")) {
            cleaned = cleaned.substring(0, cleaned.length - 2);
        }

        // Replace space with 'T' => "yyyy-MM-ddTHH:mm:ss"
        cleaned = cleaned.replace(' ', 'T');

        const d = new Date(cleaned);
        if (isNaN(d.getTime())) {
            return raw; // fallback
        }

        const dd   = String(d.getDate()).padStart(2, '0');
        const mm   = String(d.getMonth() + 1).padStart(2, '0');
        const yyyy = d.getFullYear();

        let hours  = d.getHours();
        const mins = d.getMinutes();
        const ampm = hours >= 12 ? 'PM' : 'AM';
        hours = hours % 12;
        if (hours === 0) hours = 12;

        const hhStr  = String(hours).padStart(2, '0');
        const minStr = String(mins).padStart(2, '0');

        return dd + ' - ' + mm + ' - ' + yyyy + ' (' + hhStr + ':' + minStr + ' ' + ampm + ')';
    }

    let channelTable;
    let banConfirmModal;
    let formToSubmit = null;

    $(document).ready(function () {
        // 1) Format all "Created At" cells
        document.querySelectorAll('.created-at').forEach(function (span) {
            const raw = span.getAttribute('data-raw');
            span.textContent = formatDateTime(raw);
        });

        // 2) Initialize DataTables
        channelTable = $('#channelTable').DataTable({
            dom: 'lrtip',       // hide default search box
            pageLength: 10,
            lengthMenu: [5, 10, 25, 50, 100],
            order: [[0, 'asc']]
        });

        // 3) Global search in header (admin-header.jsp)
        const globalSearchInput = document.querySelector('.topbar .search-box input');
        if (globalSearchInput) {
            globalSearchInput.setAttribute('placeholder', 'Search channels...');
            globalSearchInput.addEventListener('keyup', function () {
                const value = this.value;
                if (channelTable) {
                    channelTable.search(value).draw();
                }
            });
        }

        // 4) Ban/Unban confirm modal logic
        const modalElement = document.getElementById('banConfirmModal');
        const confirmText = document.getElementById('banConfirmText');
        const confirmOkBtn = document.getElementById('banConfirmOkBtn');

        if (modalElement && confirmText && confirmOkBtn) {
            banConfirmModal = new bootstrap.Modal(modalElement);

            // When clicking Ban / Unban button
            document.querySelectorAll('.btn-ban-toggle').forEach(function (btn) {
                btn.addEventListener('click', function (e) {
                    e.preventDefault(); // stop immediate form submit

                    const channelName = this.getAttribute('data-channel-name') || 'this channel';
                    const action = this.getAttribute('data-action') || 'ban';

                    confirmText.textContent = `Are you sure you want to ${action} "${channelName}"?`;
                    formToSubmit = this.closest('form');

                    banConfirmModal.show();
                });
            });

            // When user confirms in modal
            confirmOkBtn.addEventListener('click', function () {
                if (formToSubmit) {
                    formToSubmit.submit();
                    formToSubmit = null;
                }
            });
        }
    });
</script>
</body>
</html>
