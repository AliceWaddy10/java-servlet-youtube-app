<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<style>
    /* ---- Logout modal styles ---- */
    .logout-modal-overlay {
        position: fixed;
        inset: 0;
        background: rgba(0,0,0,0.6);
        display: none;           /* hidden by default */
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }

    .logout-modal {
        background: #fff;
        border-radius: 12px;
        width: 360px;
        max-width: 90vw;
        padding: 16px 18px 14px;
        box-shadow: 0 4px 16px rgba(0,0,0,0.3);
        color: #111;
        font-family: 'Roboto', Arial, sans-serif;
    }

    .logout-modal-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 10px;
    }

    .logout-modal-header span {
        font-size: 18px;
        font-weight: 500;
    }

    .logout-modal-close {
        border: none;
        background: transparent;
        font-size: 22px;
        cursor: pointer;
        line-height: 1;
    }

    .logout-modal-body {
        font-size: 14px;
        color: #333;
        margin-bottom: 14px;
    }

    .logout-modal-actions {
        display: flex;
        justify-content: flex-end;
        gap: 8px;
    }

    .logout-btn-cancel,
    .logout-btn-confirm {
        border-radius: 4px;
        font-size: 14px;
        padding: 8px 14px;
        cursor: pointer;
        border: none;
        transition: background-color 0.15s ease, color 0.15s ease;
    }

    .logout-btn-cancel {
        background: #e0e0e0;
        color: #111;
         margin-right: 15px;
    }
    .logout-btn-cancel:hover {
        background: #d3d3d3;
       
    }

    .logout-btn-confirm {
        background: #d32f2f;
        color: #fff;
        margin-right: 30%;
    }
    .logout-btn-confirm:hover {
        background: #b71c1c; /* darker red on hover */
    }
</style>

<div class="sidebar" id="sidebar">
    <div class="sidebar-channel">
        <c:choose>
            <c:when test="${channel.profile ne null}">
                <img src="${pageContext.request.contextPath}/channel/profile?id=${channel.id}"
                     class="sidebar-channel-avatar"
                     alt="Channel">
            </c:when>
            <c:otherwise>
                <div class="sidebar-channel-placeholder">
                    <i class="bi bi-person-fill"></i>
                </div>
            </c:otherwise>
        </c:choose>
        <div class="sidebar-channel-name">Your channel</div>
        <div class="sidebar-channel-subtitle">${channel.name}</div>
    </div>

    <ul class="sidebar-menu">
        <li>
            <a href="${pageContext.request.contextPath}/channel-dashboard"
               class="sidebar-menu-item">
                <i class="bi bi-grid-fill"></i>
                <span>Dashboard</span>
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/channel?id=${currentChannel.id}"
               class="sidebar-menu-item">
                <i class="bi bi-play-circle"></i>
                <span>Content</span>
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/channel/recently-deleted?channelId=${channel.id}"
               class="sidebar-menu-item">
                <i class="bi bi-gear"></i>
                <span>Recently Delete</span>
            </a>
        </li>
        <li>
            <!-- use JS confirm instead of direct logout -->
            <a href="${pageContext.request.contextPath}/logout"
               class="sidebar-menu-item"
               onclick="openLogoutModal(event);">
                <i class="bi bi-box-arrow-right"></i>
                <span>Logout</span>
            </a>
        </li>
    </ul>
</div>

<!-- Logout confirm modal -->
<div class="logout-modal-overlay" id="logoutModalOverlay">
    <div class="logout-modal">
        <div class="logout-modal-header">
            <span>Sign out</span>
            <button type="button"
                    class="logout-modal-close"
                    onclick="closeLogoutModal()">&times;</button>
        </div>
        <div class="logout-modal-body">
            Are you sure you want to sign out of your account?
        </div>
        <div class="logout-modal-actions">
        <button type="button"
                    class="logout-btn-confirm"
                    onclick="confirmLogout()">
                Yes, log me out
            </button>
            <button type="button"
                    class="logout-btn-cancel"
                    onclick="closeLogoutModal()">
                Cancel
            </button>
            
        </div>
    </div>
</div>

<script>
    function openLogoutModal(event) {
        // stop the <a> from navigating immediately
        if (event) event.preventDefault();
        const overlay = document.getElementById('logoutModalOverlay');
        if (overlay) {
            overlay.style.display = 'flex';
        }
    }

    function closeLogoutModal() {
        const overlay = document.getElementById('logoutModalOverlay');
        if (overlay) {
            overlay.style.display = 'none';
        }
    }

    function confirmLogout() {
        // redirect to real logout URL
        window.location.href = '<%= request.getContextPath() %>/logout';
    }

    // close when clicking outside the modal box
    document.addEventListener('click', function (e) {
        const overlay = document.getElementById('logoutModalOverlay');
        if (!overlay || overlay.style.display !== 'flex') return;

        if (e.target === overlay) {
            closeLogoutModal();
        }
    });
</script>
