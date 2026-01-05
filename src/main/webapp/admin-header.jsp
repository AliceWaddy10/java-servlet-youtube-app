<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

<style>
    /* ---- Simple logout modal styles ---- */
    .modal-overlay-logout {
        position: fixed;
        inset: 0;
        background: rgba(0, 0, 0, 0.45);
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }

    .modal-box-logout {
        background: #ffffff;
        border-radius: 10px;
        padding: 20px 24px;
        max-width: 360px;
        width: 100%;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        font-family: Arial, sans-serif;
    }

    .modal-box-logout h4 {
        margin: 0 0 8px 0;
        font-size: 18px;
        font-weight: 600;
    }

    .modal-box-logout p {
        margin: 0 0 18px 0;
        font-size: 14px;
        color: #444;
    }

    .modal-buttons-logout {
        display: flex;
        justify-content: flex-end;
        gap: 8px;
    }

    .btn-logout-cancel,
    .btn-logout-confirm {
        padding: 8px 14px;
        border-radius: 6px;
        border: none;
        font-size: 14px;
        cursor: pointer;
        transition: background-color 0.2s, color 0.2s, transform 0.1s;
    }

    .btn-logout-cancel {
        background-color: #f2f2f2;
        color: #333;
    }

    .btn-logout-cancel:hover {
        background-color: #e0e0e0;
        transform: translateY(-1px);
    }

    .btn-logout-confirm {
        background-color: #d32f2f;
        color: #ffffff;
    }

    .btn-logout-confirm:hover {
        background-color: #b71c1c;
        transform: translateY(-1px);
    }
</style>
</head>
<body>

<div class="topbar">
    <div class="logo-section">
        <div class="hamburger" onclick="toggleSidebar()">
            <i class="bi bi-list" style="font-size: 24px;"></i>
        </div>
        <a href="${pageContext.request.contextPath}/admin" class="logo">
            <i class="bi bi-youtube"></i>
            <span>Admin - Pannel</span>
        </a>
    </div>

    <div class="search-container">
        <div class="search-box">
            <!-- GLOBAL SEARCH INPUT -->
            <input type="text"
                   id="globalSearchBox"
                   placeholder="Search videos, channels, etc.">
            <button type="button" id="globalSearchButton">
                <i class="bi bi-search"></i>
            </button>
        </div>
    </div>

    <div class="right-icons">
        <!-- <button class="icon-btn" title="Create">
            <i class="bi bi-plus-circle" style="font-size: 24px;"></i>
        </button>
        <button class="icon-btn" title="Notifications">
            <i class="bi bi-bell" style="font-size: 20px;"></i>
        </button> -->
        <div class="dropdown">
            <div class="user-avatar" data-bs-toggle="dropdown">
                <c:choose>
                    <c:when test="${not empty loginuser}">
                        ${fn:substring(loginuser.firstName,0,1)}
                    </c:when>
                    <c:otherwise>A</c:otherwise>
                </c:choose>
            </div>
            <ul class="dropdown-menu dropdown-menu-end">
                <li>
				    <a class="dropdown-item"
				       href="${pageContext.request.contextPath}/admin/profile">
				        <i class="bi bi-person"></i> Profile
				    </a>
				</li>
				<!-- <li><a class="dropdown-item" href="#"><i class="bi bi-gear"></i> Settings</a></li> -->
				<li><hr class="dropdown-divider"></li>
				<li>
				    <a class="dropdown-item"
				       href="${pageContext.request.contextPath}/logout"
				       id="logoutLink">
				        <i class="bi bi-box-arrow-right"></i> Sign Out
				    </a>
				</li>
            </ul>
        </div>
    </div>
</div>

<script>
    // SIMPLE GLOBAL SEARCH USING JS
    // This will look for a table with class "video-table" and filter its rows
    // based on ANY text in the row (title, channel, status, etc.)
    document.addEventListener('DOMContentLoaded', function () {
        const input  = document.getElementById('globalSearchBox');
        const button = document.getElementById('globalSearchButton');

        function applyGlobalSearch() {
            if (!input) return;
            const query = input.value.toLowerCase().trim();

            // Example: global search over video list table (if present on the page)
            const tableBody = document.querySelector('.video-table tbody');
            if (!tableBody) return; // if this page has no video table, do nothing

            const rows = tableBody.getElementsByTagName('tr');

            for (let i = 0; i < rows.length; i++) {
                const rowText = rows[i].innerText.toLowerCase();
                if (query === '' || rowText.indexOf(query) !== -1) {
                    rows[i].style.display = '';
                } else {
                    rows[i].style.display = 'none';
                }
            }
        }

        // Live filter while typing
        if (input) {
            input.addEventListener('keyup', applyGlobalSearch);
        }

        // Optional: clicking the button triggers the same filter
        if (button) {
            button.addEventListener('click', applyGlobalSearch);
        }

        // ------- LOGOUT CONFIRM MODAL USING JS -------
        const logoutLink = document.getElementById('logoutLink');
        if (logoutLink) {
            const logoutUrl = logoutLink.getAttribute('href');

            logoutLink.addEventListener('click', function (e) {
                e.preventDefault();
                openLogoutModal(logoutUrl);
            });
        }

        function openLogoutModal(url) {
            // If modal already exists, just show it
            let overlay = document.getElementById('logoutModalOverlay');
            if (!overlay) {
                overlay = document.createElement('div');
                overlay.id = 'logoutModalOverlay';
                overlay.className = 'modal-overlay-logout';

                const box = document.createElement('div');
                box.className = 'modal-box-logout';

                box.innerHTML = `
                    <h4>Sign out?</h4>
                    <p>Are you sure you want to sign out of your account?</p>
                    <div class="modal-buttons-logout">
                        <button type="button" class="btn-logout-cancel">Cancel</button>
                        <button type="button" class="btn-logout-confirm">Sign Out</button>
                    </div>
                `;

                overlay.appendChild(box);
                document.body.appendChild(overlay);

                const cancelBtn  = box.querySelector('.btn-logout-cancel');
                const confirmBtn = box.querySelector('.btn-logout-confirm');

                cancelBtn.addEventListener('click', function () {
                    overlay.style.display = 'none';
                });

                confirmBtn.addEventListener('click', function () {
                    window.location.href = url;
                });

                // Close if clicking outside the box
                overlay.addEventListener('click', function (evt) {
                    if (evt.target === overlay) {
                        overlay.style.display = 'none';
                    }
                });
            } else {
                overlay.style.display = 'flex';
            }
        }
    });

    // Dummy sidebar toggle function (if you already have your own, keep that one)
    function toggleSidebar() {
        // your existing code here
    }
</script>

</body>
</html>
