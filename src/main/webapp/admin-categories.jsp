<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YouTube Studio - Category Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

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
            --yt-spec-call-to-action: #065fd4;
            --yt-spec-brand-background-solid: #fff;
            --yt-spec-general-background-a: #f9f9f9;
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

        /* Topbar (structure; more styling in admin-header if you want) */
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
            display: flex;
            justify-content: center;
        }

        .topbar .search-box {
            display: flex;
            border: 1px solid #ccc;
            border-radius: 20px;
            overflow: hidden;
            background: #fff;
        }

        .topbar .search-box input {
            border: none;
            padding: 6px 10px;
            outline: none;
            width: 260px;
            font-size: 14px;
        }

        .topbar .search-box button {
            border: none;
            background-color: #f2f2f2;
            padding: 6px 10px;
            cursor: pointer;
        }

        .topbar .right-icons {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .icon-btn {
            background: none;
            border: none;
            cursor: pointer;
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
            margin: 8px 0;
            border-top: 1px solid #e5e5e5;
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .page-header h1 {
            font-size: 24px;
            font-weight: 400;
            color: var(--yt-spec-text-primary);
        }

        /* Alert Messages */
        .alert-yt {
            background: #e8f5e9;
            border-left: 4px solid #4caf50;
            padding: 12px 16px;
            border-radius: 4px;
            margin-bottom: 24px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .alert-yt i {
            color: #4caf50;
            font-size: 20px;
        }

        /* Add Category Card */
        .add-category-card {
            background: white;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            padding: 24px;
            margin-bottom: 24px;
        }

        .add-category-card h3 {
            font-size: 16px;
            font-weight: 500;
            margin-bottom: 16px;
            color: var(--yt-spec-text-primary);
        }

        .add-category-form {
            display: flex;
            gap: 12px;
            align-items: flex-start;
        }

        .add-category-form .form-group {
            flex: 1;
            max-width: 400px;
        }

        .add-category-form label {
            display: block;
            font-size: 13px;
            color: var(--yt-spec-text-secondary);
            margin-bottom: 6px;
            font-weight: 500;
        }

        .add-category-form input[type="text"] {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 2px;
            font-size: 14px;
            font-family: 'Roboto', sans-serif;
            transition: border-color 0.2s;
        }

        .add-category-form input[type="text"]:focus {
            outline: none;
            border-color: var(--yt-spec-call-to-action);
            box-shadow: 0 0 0 2px rgba(6, 95, 212, 0.1);
        }

        /* Buttons */
        .btn-yt {
            padding: 10px 16px;
            font-size: 14px;
            font-weight: 500;
            border-radius: 2px;
            border: none;
            cursor: pointer;
            transition: all 0.2s;
            text-transform: uppercase;
            font-family: 'Roboto', sans-serif;
        }

        .btn-yt-primary {
            background: var(--yt-spec-call-to-action);
            color: white;
        }

        .btn-yt-primary:hover {
            background: #0551b8;
        }

        .btn-yt-secondary {
            background: transparent;
            color: var(--yt-spec-call-to-action);
            border: 1px solid #ccc;
        }

        .btn-yt-secondary:hover {
            background: var(--yt-spec-10-percent-layer);
        }

        .btn-yt-danger {
            background: transparent;
            color: #d32f2f;
            border: 1px solid #d32f2f;
        }

        .btn-yt-danger:hover {
            background: rgba(211, 47, 47, 0.05);
        }

        /* Categories Table */
        .categories-container {
            background: white;
            border: 1px solid #e5e5e5;
            border-radius: 8px;
            overflow: hidden;
        }

        .categories-header {
            padding: 16px 20px;
            border-bottom: 1px solid #e5e5e5;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .categories-header h3 {
            font-size: 16px;
            font-weight: 500;
            margin: 0;
        }

        .categories-header .count {
            font-size: 13px;
            color: var(--yt-spec-text-secondary);
            margin-left: 8px;
        }

        .categories-table {
            width: 100%;
        }

        .categories-table thead th {
            background: #f9f9f9;
            padding: 12px 20px;
            text-align: left;
            font-size: 12px;
            font-weight: 500;
            color: var(--yt-spec-text-secondary);
            text-transform: uppercase;
            border-bottom: 1px solid #e5e5e5;
        }

        .categories-table tbody td {
            padding: 16px 20px;
            font-size: 14px;
            border-bottom: 1px solid #f1f1f1;
            vertical-align: middle;
        }

        .categories-table tbody tr:hover {
            background: #f9f9f9;
        }

        .categories-table tbody tr:last-child td {
            border-bottom: none;
        }

        .category-id {
            color: var(--yt-spec-text-secondary);
            font-weight: 500;
        }

        .category-name-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .category-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            flex-shrink: 0;
        }

        .category-name-input {
            flex: 1;
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 2px;
            font-size: 14px;
            font-family: 'Roboto', sans-serif;
            transition: all 0.2s;
        }

        .category-name-input:focus {
            outline: none;
            border-color: var(--yt-spec-call-to-action);
            box-shadow: 0 0 0 2px rgba(6, 95, 212, 0.1);
        }

        .action-buttons {
            display: flex;
            gap: 8px;
            justify-content: flex-end;
        }

        .icon-btn-table {
            background: transparent;
            border: 1px solid #e5e5e5;
            padding: 8px 12px;
            border-radius: 2px;
            cursor: pointer;
            transition: all 0.2s;
            font-size: 16px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .icon-btn-table.save {
            color: #4caf50;
            border-color: #4caf50;
        }

        .icon-btn-table.save:hover {
            background: rgba(76, 175, 80, 0.05);
        }

        .icon-btn-table.delete {
            color: #d32f2f;
            border-color: #d32f2f;
        }

        .icon-btn-table.delete:hover {
            background: rgba(211, 47, 47, 0.05);
        }

        .empty-state {
            padding: 60px 20px;
            text-align: center;
        }

        .empty-state i {
            font-size: 64px;
            color: #e0e0e0;
            margin-bottom: 16px;
        }

        .empty-state h4 {
            font-size: 18px;
            font-weight: 400;
            color: var(--yt-spec-text-secondary);
            margin-bottom: 8px;
        }

        .empty-state p {
            font-size: 14px;
            color: var(--yt-spec-text-secondary);
        }

        /* Delete Modal (shared style) */
        .modal-backdrop-custom {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 3000;
            align-items: center;
            justify-content: center;
        }

        .modal-backdrop-custom.show {
            display: flex;
        }

        .modal-dialog-custom {
            background: white;
            border-radius: 8px;
            max-width: 500px;
            width: 90%;
            padding: 24px;
        }

        .modal-dialog-custom .modal-header h4 {
            font-size: 18px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .modal-dialog-custom .modal-body {
            margin: 20px 0;
            font-size: 14px;
            color: var(--yt-spec-text-secondary);
        }

        .modal-dialog-custom .modal-footer {
            display: flex;
            gap: 12px;
            justify-content: flex-end;
        }

        @media (max-width: 768px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .main-content {
                margin-left: 0;
            }

            .add-category-form {
                flex-direction: column;
            }

            .add-category-form .form-group {
                max-width: 100%;
            }

            .category-name-cell {
                flex-direction: column;
                align-items: flex-start;
            }

            .action-buttons {
                flex-direction: column;
                align-items: stretch;
            }
        }
    </style>
</head>
<body>

    <!-- Admin HEADER -->
    <jsp:include page="admin-header.jsp" />

    <!-- Admin SIDEBAR -->
    <jsp:include page="admin-sidebar.jsp" />

    <!-- Main Content -->
    <div class="main-content">
        <!-- Page Header -->
        <div class="page-header">
            <h1>Category Management</h1>
        </div>

        <!-- Success Message -->
        <c:if test="${not empty msg}">
            <div class="alert-yt">
                <i class="bi bi-check-circle-fill"></i>
                <span>${msg}</span>
            </div>
        </c:if>

        <!-- Add Category Card -->
        <div class="add-category-card">
            <h3>Add New Category</h3>
            <form class="add-category-form"
                  action="${pageContext.request.contextPath}/admin/categories"
                  method="post">
                <input type="hidden" name="action" value="create">
                <div class="form-group">
                    <label for="categoryName">Category Name</label>
                    <input type="text"
                           id="categoryName"
                           name="name"
                           placeholder="Enter category name (e.g., Gaming, Music, Education)"
                           required>
                </div>
                <button type="submit" class="btn-yt btn-yt-primary" style="margin-top: 23px;">
                    <i class="bi bi-plus-circle"></i> Add Category
                </button>
            </form>
        </div>

        <!-- Categories List -->
        <div class="categories-container">
            <div class="categories-header">
                <div>
                    <h3>
                        All Categories
                        <span class="count">(${not empty categories ? categories.size() : 0})</span>
                    </h3>
                </div>
            </div>

            <c:choose>
                <c:when test="${empty categories}">
                    <div class="empty-state">
                        <i class="bi bi-folder-x"></i>
                        <h4>No categories yet</h4>
                        <p>Create your first category to organize your videos</p>
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="categories-table">
                        <thead>
                            <tr>
                                <th style="width: 80px;">No</th>
                                <th>Category Name</th>
                                <th style="width: 180px; text-align: right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${categories}" varStatus="cat">
                                <tr>
                                    <td>
                                        <span class="category-id">${cat.count}</span>
                                    </td>
                                    <td>
                                        <form id="editForm${c.id}"
                                              action="${pageContext.request.contextPath}/admin/categories"
                                              method="post"
                                              style="margin: 0;">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="id" value="${c.id}">
                                            <div class="category-name-cell">
                                                <div class="category-icon">
                                                    ${c.name.substring(0, 1).toUpperCase()}
                                                </div>
                                                <input type="text"
                                                       name="name"
                                                       value="${c.name}"
                                                       class="category-name-input"
                                                       id="nameInput${c.id}"
                                                       required>
                                            </div>
                                        </form>
                                    </td>
                                    <td style="text-align: right;">
                                        <div class="action-buttons">
                                            <button type="button"
                                                    class="icon-btn-table save"
                                                    onclick="document.getElementById('editForm${c.id}').submit();"
                                                    title="Save changes">
                                                <i class="bi bi-check-lg"></i> Save
                                            </button>
                                            <button type="button"
                                                    class="icon-btn-table delete"
                                                    onclick="showDeleteModal(${c.id}, '${c.name}')"
                                                    title="Delete category">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal-backdrop-custom" id="deleteModal">
        <div class="modal-dialog-custom">
            <div class="modal-header">
                <h4>Delete Category</h4>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete the category "<strong id="categoryNameModal"></strong>"?</p>
                <p style="margin-top: 12px; color: #d32f2f;">
                    <i class="bi bi-exclamation-triangle"></i>
                    This action cannot be undone. All videos in this category will be uncategorized.
                </p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn-yt btn-yt-secondary" onclick="closeDeleteModal()">
                    Cancel
                </button>
                <form id="deleteForm"
                      action="${pageContext.request.contextPath}/admin/categories"
                      method="post"
                      style="display: inline; margin: 0;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" id="deleteCategoryId">
                    <button type="submit" class="btn-yt btn-yt-danger">
                        <i class="bi bi-trash"></i> Delete
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleSidebar() {
            const sidebar = document.getElementById('sidebar');
            if (!sidebar) return;
            sidebar.classList.toggle('active');
            if (sidebar.classList.contains('active')) {
                sidebar.style.transform = 'translateX(0)';
            } else {
                sidebar.style.transform = 'translateX(-100%)';
            }
        }

        function showDeleteModal(categoryId, categoryName) {
            document.getElementById('deleteCategoryId').value = categoryId;
            document.getElementById('categoryNameModal').textContent = categoryName;
            document.getElementById('deleteModal').classList.add('show');
        }

        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.remove('show');
        }

        // Close modal when clicking outside
        document.getElementById('deleteModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeDeleteModal();
            }
        });

        // Auto-hide alert after 5 seconds
        setTimeout(function() {
            const alert = document.querySelector('.alert-yt');
            if (alert) {
                alert.style.transition = 'opacity 0.5s';
                alert.style.opacity = '0';
                setTimeout(() => alert.remove(), 500);
            }
        }, 5000);
    </script>
</body>
</html>
