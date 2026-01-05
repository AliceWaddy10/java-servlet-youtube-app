<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!-- Styles for the account settings & logout modals -->
<style>
    .account-modal-overlay {
        position: fixed;
        inset: 0;
        background: rgba(0,0,0,0.6);
        display: none;               /* hidden by default */
        align-items: center;
        justify-content: center;
        z-index: 9999;
    }

    .account-modal {
        background: #fff;
        border-radius: 12px;
        width: 420px;
        max-height: 80vh;
        padding: 16px;
        box-shadow: 0 4px 16px rgba(0,0,0,0.3);
        display: flex;
        flex-direction: column;
    }

    .account-modal-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 12px;
    }

    .account-modal-header span {
        font-size: 18px;
        font-weight: 500;
    }

    .account-modal-close {
        border: none;
        background: transparent;
        font-size: 22px;
        cursor: pointer;
        line-height: 1;
    }

    .account-modal-body {
        overflow-y: auto;
        max-height: 60vh;
        font-size: 14px;
        color: #333;
    }

    .confirm-box {
        margin-top: 12px;
        padding: 10px 12px;
        border-radius: 8px;
        background: #fff3e0;
        border: 1px solid #ffb74d;
        display: none; /* hidden until user clicks Deactivate */
    }

    /* Logout confirm primary button */
    .btn-logout-yes {
        background:#d32f2f;
        color:#fff;
        border:none;
        border-radius:4px;
        padding:8px 14px;
        font-size:14px;
        cursor:pointer;
        transition: background 0.2s ease, transform 0.1s ease;
        margin-left: 80px;
    }

    .btn-logout-yes:hover {
        background:#b71c1c;   /* darker red on hover */
        transform: translateY(-1px);
    }
</style>

<div class="sidebar">
    <!-- HOME -->
    <!-- HOME -->
<div class="sidebar-item"
     onclick="location.href='${pageContext.request.contextPath}/user'">
    <i class="fas fa-home"></i>
    <span>Home</span>
</div>

<!-- TRENDING -->
<div class="sidebar-item"
     onclick="location.href='${pageContext.request.contextPath}/trending'">
    <i class="fas fa-fire"></i>
    <span>Trending</span>
</div>

<div class="sidebar-divider"></div>
    <!-- SUBSCRIPTIONS -->
    <c:if test="${not empty subs}">
        <div class="sidebar-title">Subscriptions</div>

        <c:forEach var="s" items="${subs}" varStatus="st">
            <c:if test="${st.count <= 7}">
                <div class="sidebar-sub-channel"
                     onclick="location.href='${pageContext.request.contextPath}/channel?id=${s.channelId}'">
                    <div class="sidebar-sub-avatar">
                        <img src="${pageContext.request.contextPath}/channel/profile?id=${s.channelId}"
                             onerror="this.style.display='none';" />
                    </div>
                    <div class="sidebar-sub-name">${s.channelName}</div>
                </div>
            </c:if>
        </c:forEach>

        <c:if test="${fn:length(subs) > 7}">
            <div class="sidebar-sub-channel"
                 onclick="location.href='${pageContext.request.contextPath}/user/subscriptions'">
                <div class="sidebar-sub-avatar">
                    <i class="fas fa-chevron-down"
                       style="font-size:11px;margin-left:6px;margin-top:6px;"></i>
                </div>
                <div class="sidebar-sub-name">Show more</div>
            </div>
        </c:if>
    </c:if>

    <div class="sidebar-divider"></div>

    <!-- HISTORY -->
    <div class="sidebar-item"
         onclick="location.href='${pageContext.request.contextPath}/history'">
        <i class="fas fa-history"></i>
        <span>History</span>
    </div>

    <!-- LIBRARY -->
    <div class="sidebar-item"
         onclick="location.href='${pageContext.request.contextPath}/saved-videos'">
        <i class="fas fa-bookmark"></i>
        <span>Library</span>
    </div>

    <!-- LIKED VIDEOS -->
    <div class="sidebar-item"
         onclick="location.href='${pageContext.request.contextPath}/liked-videos'">
        <i class="fas fa-thumbs-up"></i>
        <span>Liked Videos</span>
    </div>

    <div class="sidebar-divider"></div>

    <!-- ACCOUNT SECTION -->
    <div class="sidebar-title">Account</div>

    <!-- Account settings: open modal only (no navigation) -->
    <div class="sidebar-item"
         onclick="openAccountModal();">
        <i class="fa fa-gear"></i>
        <span>Account settings</span>
    </div>

    <!-- LOGOUT: open custom confirmation modal -->
    <div class="sidebar-item"
         onclick="openLogoutModal();">
        <i class="fas fa-sign-out-alt"></i>
        <span>Logout</span>
    </div>
</div>

<!-- ACCOUNT SETTINGS MODAL (INSIDE SIDEBAR INCLUDE) -->
<div class="account-modal-overlay" id="accountModalOverlay">
    <div class="account-modal">
        <div class="account-modal-header">
            <span>Account settings</span>
            <button type="button"
                    class="account-modal-close"
                    onclick="closeAccountModal()">&times;</button>
        </div>
        <div class="account-modal-body">
            <c:if test="${empty loginuser}">
                <p>You must be logged in to manage your account.</p>
            </c:if>

            <c:if test="${not empty loginuser}">
                <p style="margin-bottom:8px;">
                    Logged in as
                    <strong>${loginuser.username}</strong>
                    (${loginuser.email})
                </p>

                <p style="font-size:13px;color:#606060;margin-bottom:12px;">
                    Deactivating your account will log you out immediately.
                    When you log in again later, your account will be reactivated automatically.
                </p>

                <!-- Form for deactivation -->
                <form id="accountDeactivateForm"
                      action="${pageContext.request.contextPath}/account-deactivate"
                      method="post">
                    <input type="hidden" name="userId" value="${loginuser.userId}" />
                    <input type="hidden" name="deactivate" value="1" />

                    <!-- First click: show custom confirm box -->
                    <button type="button"
                            onclick="showDeactivateConfirm()"
                            style="background:#d32f2f;color:#fff;border:none;border-radius:4px;padding:8px 14px;font-size:14px;cursor:pointer;">
                        Deactivate my account
                    </button>

                    <button type="button"
                            onclick="closeAccountModal()"
                            style="margin-left:8px;background:#e0e0e0;border:none;border-radius:4px;padding:8px 14px;font-size:14px;cursor:pointer;">
                        Cancel
                    </button>

                    <!-- Custom confirm box (no browser confirm()) -->
                    <div id="deactivateConfirmBox" class="confirm-box">
                        <div style="margin-bottom:8px;">
                            Are you sure you want to deactivate your account?
                        </div>
                        <button type="button"
                                onclick="submitDeactivateForm()
"
                                style="background:#d32f2f;color:#fff;border:none;border-radius:4px;padding:6px 12px;font-size:13px;cursor:pointer;">
                            Yes, deactivate
                        </button>
                        <button type="button"
                                onclick="hideDeactivateConfirm()"
                                style="margin-left:8px;background:#e0e0e0;border:none;border-radius:4px;padding:6px 12px;font-size:13px;cursor:pointer;">
                            No, keep my account
                        </button>
                    </div>
                </form>
            </c:if>
        </div>
    </div>
</div>

<!-- LOGOUT CONFIRMATION MODAL -->
<div class="account-modal-overlay" id="logoutModalOverlay">
    <div class="account-modal">
        <div class="account-modal-header">
            <span>Confirm logout</span>
            <button type="button"
                    class="account-modal-close"
                    onclick="closeLogoutModal()">&times;</button>
        </div>
        <div class="account-modal-body">
            <p style="margin-bottom:30px; text-align: center;">
                Are you sure you want to log out?
            </p>
            <div>
                <button type="button"
                        class="btn-logout-yes"
                        onclick="confirmLogout()">
                    Yes, log me out
                </button>
                <button type="button"
                        onclick="closeLogoutModal()"
                        style="margin-left:8px;background:#e0e0e0;border:none;border-radius:4px;padding:8px 14px;font-size:14px;cursor:pointer;">
                    Cancel
                </button>
            </div>
        </div>
    </div>
</div>

<script>
    // Open / close Account modal
    function openAccountModal() {
        var overlay = document.getElementById('accountModalOverlay');
        if (overlay) {
            overlay.style.display = 'flex';
        }
    }

    function closeAccountModal() {
        var overlay = document.getElementById('accountModalOverlay');
        if (overlay) {
            overlay.style.display = 'none';
            hideDeactivateConfirm();
        }
    }

    // Show / hide the custom confirm box (inside Account modal)
    function showDeactivateConfirm() {
        var box = document.getElementById('deactivateConfirmBox');
        if (box) {
            box.style.display = 'block';
        }
    }

    function hideDeactivateConfirm() {
        var box = document.getElementById('deactivateConfirmBox');
        if (box) {
            box.style.display = 'none';
        }
    }

    // Actually submit the deactivate form
    function submitDeactivateForm() {
        var form = document.getElementById('accountDeactivateForm');
        if (form) {
            form.submit();
        }
    }

    // ---------- Logout modal ----------
    function openLogoutModal() {
        var overlay = document.getElementById('logoutModalOverlay');
        if (overlay) {
            overlay.style.display = 'flex';
        }
    }

    function closeLogoutModal() {
        var overlay = document.getElementById('logoutModalOverlay');
        if (overlay) {
            overlay.style.display = 'none';
        }
    }

    function confirmLogout() {
        // redirect to logout URL
        window.location.href = '${pageContext.request.contextPath}/logout';
    }
    // -----------------------------------

    // Close modals when clicking outside the box
    document.addEventListener('click', function(e) {
        var accountOverlay = document.getElementById('accountModalOverlay');
        var logoutOverlay = document.getElementById('logoutModalOverlay');

        if (accountOverlay && e.target === accountOverlay) {
            closeAccountModal();
        }

        if (logoutOverlay && e.target === logoutOverlay) {
            closeLogoutModal();
        }
    });
</script>
