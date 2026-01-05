<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<%@ page import="java.util.List" %>
<%@ page import="Model.UsersBean" %>
<%@ page import="Model.ChannelBean" %>
<%@ page import="Repository.ChannelRepository" %>

<%
    // Ensure myChannels is available for the "Switch account" modal
    UsersBean headerUser = (UsersBean) session.getAttribute("loginuser");

    @SuppressWarnings("unchecked")
    List<ChannelBean> headerMyChannels =
            (List<ChannelBean>) request.getAttribute("myChannels");

    if (headerUser != null && headerUser.getRoleId() == 2 && headerMyChannels == null) {
        ChannelRepository headerRepo = new ChannelRepository();
        headerMyChannels = headerRepo.getChannelsByUser(headerUser.getUserId());
        request.setAttribute("myChannels", headerMyChannels);
    }
%>

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet"/>

<style>
    * {
        box-sizing: border-box;
        font-family: 'Roboto', Arial, sans-serif;
    }

    .yt-avatar-sm,
    .yt-avatar-md {
        border-radius: 50%;
        background-color: #ff0000;
        overflow: hidden;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        color: #fff;
        text-transform: uppercase;
        font-weight: 500;
    }

    .yt-avatar-sm {
        width: 32px;
        height: 32px;
        font-size: 14px;
    }

    .yt-avatar-md {
        width: 40px;
        height: 40px;
        font-size: 16px;
    }

    .yt-avatar-sm img,
    .yt-avatar-md img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }

    .dropdown-notifications {
        width: 420px;
        max-height: 600px;
        overflow-y: auto;
    }

    .notif-thumb {
        width: 120px;
        height: 68px;
        border-radius: .5rem;
        overflow: hidden;
        background: #ddd;
        flex-shrink: 0;
    }

    .notif-thumb img {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    /* YouTube-style Search Bar */
    .yt-search-form {
        display: flex;
        align-items: center;
        max-width: 600px;
    }

    .yt-search-wrapper {
        display: flex;
        flex: 1;
        border: 1px solid #ccc;
        border-radius: 40px;
        overflow: hidden;
        transition: border-color 0.2s;
    }

    .yt-search-wrapper:focus-within {
        border-color: #1c62b9;
        box-shadow: 0 1px 6px rgba(32, 33, 36, 0.28);
    }

    .yt-search-input {
        flex: 1;
        border: none;
        outline: none;
        padding: 10px 16px;
        font-size: 16px;
        background: transparent;
    }

    .yt-search-input::placeholder {
        color: #888;
    }

    .yt-search-btn {
        border: none;
        background-color: #f8f8f8;
        padding: 0 25px;
        cursor: pointer;
        border-left: 1px solid #d3d3d3;
        transition: background-color 0.2s;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .yt-search-btn:hover {
        background-color: #f0f0f0;
    }

    .yt-search-btn i {
        color: #030303;
        font-size: 18px;
    }

    @media (max-width: 768px) {
        .yt-search-form {
            max-width: 400px;
        }
    }

    @media (max-width: 576px) {
        .yt-search-form {
            display: none;
        }
    }

    /* Switch channel modal */
    .channel-switch-card {
        display: flex;
        align-items: center;
        padding: 10px 4px;
        border-radius: 8px;
        cursor: pointer;
        text-decoration: none;
        color: inherit;
    }

    .channel-switch-card:hover {
        background-color: #f2f2f2;
        text-decoration: none;
        color: inherit;
    }

    .channel-switch-avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        overflow: hidden;
        background: #ff0000;
        display: flex;
        align-items: center;
        justify-content: center;
        color: #fff;
        font-weight: 500;
        text-transform: uppercase;
        margin-right: 12px;
        flex-shrink: 0;
    }

    .channel-switch-avatar img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }

    .channel-switch-name {
        font-size: 14px;
        font-weight: 500;
    }

    .channel-switch-sub {
        font-size: 12px;
        color: #606060;
    }

    .channel-switch-badge {
        margin-left: auto;
        font-size: 11px;
    }
</style>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container-fluid px-3">

        <!-- Brand -->
        <a class="navbar-brand d-flex align-items-center"
           href="${pageContext.request.contextPath}/user" style="width: 25%">
            <i class="fab fa-youtube text-danger me-1" style="font-size: 28px;"></i>
            <span class="fw-bold" style="font-size: 20px;">YouTube</span>
        </a>

        <!-- Search -->
        <form class="yt-search-form flex-grow-1 mx-3" onsubmit="return false;">
            <div class="yt-search-wrapper">
                <input id="globalSearchInput"
                       class="yt-search-input"
                       type="search"
                       placeholder="Search"
                       aria-label="Search">
                <button id="globalSearchBtn"
                        class="yt-search-btn"
                        type="button"
                        title="Search">
                    <i class="fas fa-search"></i>
                </button>
            </div>
        </form>

        <!-- Right side -->
        <ul class="navbar-nav ms-auto align-items-center">

            <!-- Notifications -->
            <c:if test="${not empty loginuser}">
                <li class="nav-item dropdown me-2">
                    <a class="nav-link position-relative"
                       href="#"
                       id="notifDropdownToggle"
                       role="button"
                       data-bs-toggle="dropdown"
                       aria-expanded="false"
                       title="Notifications">
                        <i class="fas fa-bell" style="font-size: 20px;"></i>

                        <c:if test="${unreadCount != null && unreadCount > 0}">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"
                                  style="font-size: 10px; padding: 2px 5px;">
                                <c:choose>
                                    <c:when test="${unreadCount > 9}">9+</c:when>
                                    <c:otherwise>${unreadCount}</c:otherwise>
                                </c:choose>
                            </span>
                        </c:if>
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end dropdown-notifications mt-2"
                        aria-labelledby="notifDropdownToggle"
                        id="notifDropdownMenu">
                        <li><h6 class="dropdown-header">Notifications</h6></li>

                        <c:if test="${empty notifications}">
                            <li>
                                <span class="dropdown-item-text text-muted">
                                    No notifications
                                </span>
                            </li>
                        </c:if>

                        <c:forEach var="n" items="${notifications}">
                            <li>
                                <a class="dropdown-item d-flex ${n.read ? '' : 'bg-light'}"
                                   href="${pageContext.request.contextPath}/watch?id=${n.videoId}">
                                    <div class="notif-thumb me-2">
                                        <img src="${pageContext.request.contextPath}/thumbnail?id=${n.videoId}"
                                             alt="thumb">
                                    </div>
                                    <div>
                                        <div class="fw-semibold small">
                                            <strong>${n.channelName}</strong> uploaded: ${n.videoTitle}
                                        </div>
                                        <div class="text-muted small">
                                            ${n.timeAgo}
                                        </div>
                                    </div>
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </li>
            </c:if>

            <!-- User avatar / menu -->
            <li class="nav-item dropdown">
                <c:choose>
                    <c:when test="${not empty loginuser}">
                        <!-- Logged-in user -->
                        <a class="nav-link p-0"
                           href="#"
                           id="userMenuToggle"
                           role="button"
                           data-bs-toggle="dropdown"
                           aria-expanded="false">
                            <div class="yt-avatar-sm">
                                <img src="${pageContext.request.contextPath}/user/profile-image?id=${loginuser.userId}"
                                     alt="Profile"
                                     onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(loginuser.firstName,0,1)}';">
                            </div>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end mt-2"
                            aria-labelledby="userMenuToggle"
                            style="min-width: 320px;">

                            <!-- Top: account info -->
                            <li class="px-3 py-2 border-bottom">
                                <div class="d-flex align-items-center">
                                    <div class="yt-avatar-md me-2">
                                        <img src="${pageContext.request.contextPath}/user/profile-image?id=${loginuser.userId}"
                                             alt="Profile"
                                             onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(loginuser.firstName,0,1)}';">
                                    </div>
                                    <div>
                                        <div class="fw-semibold">
                                            ${loginuser.firstName} ${loginuser.lastName}
                                        </div>
                                        <div class="text-muted small">
                                            ${loginuser.email}
                                        </div>
                                    </div>
                                </div>
                            </li>

                            <!-- Current channel block (if any) -->
                            <c:if test="${not empty currentChannel}">
                                <li class="px-3 py-2 border-bottom">
                                    <div class="d-flex align-items-center mb-1">
                                        <div class="channel-switch-avatar me-2">
                                            <img src="${pageContext.request.contextPath}/channel/profile?id=${currentChannel.id}"
                                                 alt="Channel"
                                                 onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(currentChannel.name,0,1)}';">
                                        </div>
                                        <div>
                                            <div class="fw-semibold small">
                                                ${currentChannel.name}
                                            </div>
                                            <div class="text-muted small">
                                                Your channel
                                                <c:if test="${currentChannel.ban}">
                                                    <span class="badge bg-danger ms-1">Banned</span>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- View channel: JS will block if banned -->
                                    <a class="small text-primary text-decoration-none js-view-channel-link"
                                       href="${pageContext.request.contextPath}/channel?id=${currentChannel.id}"
                                       data-channel-banned="${currentChannel.ban}">
                                        View your channel
                                    </a>
                                </li>
                            </c:if>

                            <!-- View profile (modal) -->
                            <li>
                                <a class="dropdown-item"
                                   href="javascript:void(0)"
                                   onclick="openProfileModal();">
                                    <i class="fas fa-user-circle me-2"></i>
                                    View profile
                                </a>
                            </li>

                            <li><hr class="dropdown-divider"></li>

                            <!-- Other menu items -->
                            <li>
                                <a class="dropdown-item"
                                   href="${pageContext.request.contextPath}/user/channel?action=new">
                                    <i class="fas fa-plus-circle me-2"></i>
                                    Create a channel
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item"
                                   href="javascript:void(0)"
                                   onclick="openChannelModal();">
                                    <i class="fas fa-exchange-alt me-2"></i>
                                    Switch channel
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item"
                                   href="${pageContext.request.contextPath}/user/channel">
                                    <i class="fas fa-tv me-2"></i>
                                    My channels
                                </a>
                            </li>

                            <li><hr class="dropdown-divider"></li>

                            <li>
                                <a class="dropdown-item"
                                   href="${pageContext.request.contextPath}/logout">
                                    <i class="fas fa-sign-out-alt me-2"></i>
                                    Sign out
                                </a>
                            </li>
                        </ul>
                    </c:when>

                    <c:otherwise>
                        <!-- Guest user -->
                        <a class="nav-link p-0"
                           href="#"
                           id="guestMenuToggle"
                           role="button"
                           data-bs-toggle="dropdown"
                           aria-expanded="false">
                            <div class="yt-avatar-sm" style="background-color: #065fd4;">
                                <i class="fas fa-user"></i>
                            </div>
                        </a>

                        <ul class="dropdown-menu dropdown-menu-end mt-2"
                            aria-labelledby="guestMenuToggle"
                            style="min-width: 280px;">
                            <li class="px-3 py-3">
                                <div class="d-flex align-items-start">
                                    <i class="fas fa-user-circle text-primary me-2"
                                       style="font-size: 24px;"></i>
                                    <div>
                                        <p class="mb-2 small">
                                            Sign in to like videos, comment, and subscribe.
                                        </p>
                                        <a href="${pageContext.request.contextPath}/login"
                                           class="btn btn-primary btn-sm d-flex align-items-center justify-content-center">
                                            <i class="fas fa-user-circle me-2"></i>
                                            Sign in
                                        </a>
                                    </div>
                                </div>
                            </li>
                        </ul>
                    </c:otherwise>
                </c:choose>
            </li>
        </ul>
    </div>
</nav>

<!-- Switch Channel Modal -->
<div class="modal fade" id="channelSwitchModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Switch account</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"
                        aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <c:choose>
                    <c:when test="${not empty myChannels}">
                        <c:forEach var="ch" items="${myChannels}">
                            <a class="channel-switch-card js-switch-channel-link
                                      <c:if test='${ch.ban}'>opacity-75</c:if>"
                               href="${pageContext.request.contextPath}/switch-channel?channelId=${ch.id}"
                               data-channel-banned="${ch.ban}">
                                <div class="channel-switch-avatar">
                                    <img src="${pageContext.request.contextPath}/channel/profile?id=${ch.id}"
                                         alt="Channel"
                                         onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(ch.name,0,1)}';">
                                </div>
                                <div>
                                    <div class="channel-switch-name">${ch.name}</div>
                                    <div class="channel-switch-sub">
                                        Your channel
                                    </div>
                                </div>
                                <c:if test="${ch.ban}">
                                    <span class="badge bg-danger channel-switch-badge">Banned</span>
                                </c:if>
                            </a>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <p class="mb-0 text-muted">
                            You don't have any channels yet.
                        </p>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="modal-footer border-0 pt-0">
                <a class="channel-switch-card w-100"
                   href="${pageContext.request.contextPath}/user/channel?action=new">
                    <div class="channel-switch-avatar"
                         style="background-color: transparent; border: 1px solid #d3d3d3;">
                        <i class="fas fa-plus"></i>
                    </div>
                    <div>
                        <div class="channel-switch-name">Create a channel</div>
                    </div>
                </a>
            </div>
        </div>
    </div>
</div>

<!-- VIEW PROFILE MODAL -->
<div class="modal fade" id="userProfileModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Your profile</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"
                        aria-label="Close"></button>
            </div>
            <div class="modal-body">

                <div class="d-flex align-items-center mb-3">
                    <div class="yt-avatar-md me-3">
                        <img src="${pageContext.request.contextPath}/user/profile-image?id=${loginuser.userId}"
                             alt="Profile"
                             onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(loginuser.firstName,0,1)}';">
                    </div>
                    <div>
                        <div class="fw-semibold">
                            ${loginuser.firstName} ${loginuser.lastName}
                        </div>
                        <div class="text-muted small">
                            ${loginuser.email}
                        </div>
                    </div>
                </div>

                <div class="border rounded-3 p-3 bg-light">
                    <div class="mb-2">
                        <span class="text-muted small d-block">Username</span>
                        <span>${loginuser.username}</span>
                    </div>
                    <div class="mb-2">
                        <span class="text-muted small d-block">Email</span>
                        <span>${loginuser.email}</span>
                    </div>
                    <div class="mb-2">
                        <span class="text-muted small d-block">First name</span>
                        <span>${loginuser.firstName}</span>
                    </div>
                    <div class="mb-0">
                        <span class="text-muted small d-block">Last name</span>
                        <span>${loginuser.lastName}</span>
                    </div>
                </div>

            </div>
            <div class="modal-footer">

                <button type="button"
                        class="btn btn-outline-primary btn-sm"
                        onclick="openEditProfileModal();">
                    Edit profile
                </button>
                <button type="button"
                        class="btn btn-secondary btn-sm"
                        data-bs-dismiss="modal">
                    Close
                </button>
            </div>
        </div>
    </div>
</div>

<!-- EDIT PROFILE MODAL -->
<div class="modal fade" id="userProfileEditModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/user/profile-update"
                  enctype="multipart/form-data">
                <div class="modal-header">
                    <h5 class="modal-title">Edit profile</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"
                            aria-label="Close"></button>
                </div>
                <div class="modal-body">

                    <c:if test="${not empty sessionScope.profileMsg}">
                        <div class="alert alert-info py-2">
                            ${sessionScope.profileMsg}
                        </div>
                        <c:remove var="profileMsg" scope="session"/>
                    </c:if>

                    <div class="d-flex align-items-center mb-3">
                        <div class="yt-avatar-md me-3">
                            <img src="${pageContext.request.contextPath}/user/profile-image?id=${loginuser.userId}"
                                 alt="Profile"
                                 onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(loginuser.firstName,0,1)}';">
                        </div>
                        <div>
                            <div class="fw-semibold">
                                ${loginuser.firstName} ${loginuser.lastName}
                            </div>
                            <div class="text-muted small">
                                Change your basic info
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Profile image</label>
                        <input type="file" class="form-control" name="profile" accept="image/*">
                        <div class="form-text">Max 2 MB. Leave empty to keep current image.</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <div class="input-group">
                            <span class="input-group-text">@</span>
                            <input type="text"
                                   class="form-control"
                                   name="username"
                                   value="${fn:substring(loginuser.username,1,fn:length(loginuser.username))}"
                                   required>
                        </div>
                        <div class="form-text">Letters and numbers only, 4–20 characters.</div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email"
                               class="form-control"
                               name="email"
                               value="${loginuser.email}"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">First name</label>
                        <input type="text"
                               class="form-control"
                               name="firstName"
                               value="${loginuser.firstName}"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Last name</label>
                        <input type="text"
                               class="form-control"
                               name="lastName"
                               value="${loginuser.lastName}"
                               required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password"
                               class="form-control"
                               name="password"
                               value="${loginuser.password}"
                               required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="submit"
                            class="btn btn-primary btn-sm">
                        Save changes
                    </button>
                    <button type="button"
                            class="btn btn-secondary btn-sm"
                            data-bs-dismiss="modal">
                        Cancel
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- GLOBAL: BANNED CHANNEL MODAL -->
<div class="modal fade" id="bannedChannelModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    Channel banned
                </h5>
                <button type="button" class="btn-close btn-close-white"
                        data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>Your channel has been banned by an administrator.</p>
                <p class="mb-0">You cannot view or switch to this channel until the ban is removed.</p>
            </div>
            <div class="modal-footer">
                <button type="button"
                        class="btn btn-secondary btn-sm"
                        data-bs-dismiss="modal">
                    OK
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const contextPath = '${pageContext.request.contextPath}';

        // --- Search ---
        const searchInput = document.getElementById('globalSearchInput');
        const searchButton = document.getElementById('globalSearchBtn');

        function doSearch() {
            if (!searchInput) return;
            const q = searchInput.value.trim();
            if (q !== '') {
                window.location.href = contextPath + '/search?q=' +
                    encodeURIComponent(q);
            }
        }

        if (searchButton && searchInput) {
            searchButton.addEventListener('click', doSearch);
            searchInput.addEventListener('keypress', function (e) {
                if (e.key === 'Enter') {
                    doSearch();
                }
            });
        }

        // --- Notifications: mark as read when dropdown opened once ---
        const notifToggleEl = document.getElementById('notifDropdownToggle');
        const notifBadge = notifToggleEl ?
            notifToggleEl.querySelector('.badge') : null;
        let notificationsMarked = false;

        if (notifToggleEl) {
            notifToggleEl.addEventListener('shown.bs.dropdown', function () {
                if (notificationsMarked) return;
                fetch(contextPath + '/notifications/mark-read', {
                    method: 'POST'
                }).then(function () {
                    notificationsMarked = true;
                    if (notifBadge) {
                        notifBadge.style.display = 'none';
                    }
                }).catch(function (err) {
                    console.log('mark-read error', err);
                });
            });
        }

        // ===== BANNED CHANNEL CLICK HANDLING =====
        const bannedModalEl = document.getElementById('bannedChannelModal');
        const bannedModal = bannedModalEl ? new bootstrap.Modal(bannedModalEl, {
            backdrop: 'static',
            keyboard: true
        }) : null;

        function handleBannedChannelClick(event) {
            const target = event.currentTarget;
            const bannedAttr = target.getAttribute('data-channel-banned');
            const isBanned = (bannedAttr === 'true');
            if (isBanned) {
                event.preventDefault();
                if (bannedModal) {
                    bannedModal.show();
                }
            }
        }

        // switch channel cards
        document.querySelectorAll('.js-switch-channel-link')
            .forEach(function (el) {
                el.addEventListener('click', handleBannedChannelClick);
            });

        // "View your channel" link
        document.querySelectorAll('.js-view-channel-link')
            .forEach(function (el) {
                el.addEventListener('click', handleBannedChannelClick);
            });
    });

    function openChannelModal() {
        const modalEl = document.getElementById('channelSwitchModal');
        if (!modalEl) return;
        const m = new bootstrap.Modal(modalEl);
        m.show();
    }

    function openProfileModal() {
        const modalEl = document.getElementById('userProfileModal');
        if (!modalEl) return;
        const m = new bootstrap.Modal(modalEl);
        m.show();
    }

    function openEditProfileModal() {
        // close view modal (if open) and open edit modal
        const viewEl = document.getElementById('userProfileModal');
        if (viewEl) {
            const viewModal = bootstrap.Modal.getInstance(viewEl) || new bootstrap.Modal(viewEl);
            viewModal.hide();
        }
        const editEl = document.getElementById('userProfileEditModal');
        if (!editEl) return;
        const editModal = new bootstrap.Modal(editEl);
        editModal.show();
    }
</script>
