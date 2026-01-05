<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>
<c:choose>
    <c:when test="${channel != null}">Edit Channel</c:when>
    <c:otherwise>Create Channel</c:otherwise>
</c:choose>
</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=YouTube+Sans:wght@500;700&display=swap" rel="stylesheet">
<style>
:root {
    --yt-spec-brand-button-background: #065fd4;
    --yt-spec-text-primary: #030303;
    --yt-spec-text-secondary: #606060;
    --yt-spec-10-percent-layer: rgba(0, 0, 0, 0.05);
    --yt-spec-filled-button-focus-outline: rgba(6, 95, 212, 0.3);
    --yt-spec-call-to-action: #065fd4;
    --yt-spec-brand-background-solid: #ffffff;
    --yt-spec-general-background-a: #f9f9f9;
    --yt-spec-general-background-b: #ffffff;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Roboto', sans-serif;
    background-color: var(--yt-spec-general-background-a);
    color: var(--yt-spec-text-primary);
    line-height: 1.6;
}

/* ===== SIDEBAR CSS (match user-dashboard.jsp) ===== */

.sidebar {
    position: fixed;
    top: 56px;             /* height of header */
    left: 0;
    bottom: 0;
    width: 240px;
    background: #ffffff;
    border-right: 1px solid #e5e5e5;
    padding: 12px 0;
    overflow-y: auto;
}

.sidebar-item {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 10px 24px;
    font-size: 14px;
    cursor: pointer;
    color: #030303;
}

.sidebar-item i {
    width: 20px;
    text-align: center;
    font-size: 16px;
}

.sidebar-item span {
    white-space: nowrap;
}

.sidebar-item:hover {
    background-color: #f2f2f2;
}

.sidebar-divider {
    height: 1px;
    background: #e5e5e5;
    margin: 8px 0;
}

.sidebar-title {
    font-size: 13px;
    font-weight: 500;
    color: #606060;
    padding: 8px 24px 4px;
    text-transform: uppercase;
}

/* subscriptions in sidebar */
.sidebar-sub-channel {
    display: flex;
    align-items: center;
    padding: 8px 24px;
    cursor: pointer;
    font-size: 14px;
    color: #030303;
}

.sidebar-sub-channel:hover {
    background-color: #f2f2f2;
}

.sidebar-sub-avatar {
    width: 24px;
    height: 24px;
    border-radius: 50%;
    overflow: hidden;
    margin-right: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.sidebar-sub-avatar img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.sidebar-sub-name {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
}

/* ===== MAIN CONTENT (shifted right of sidebar) ===== */

.page-wrapper {
    min-height: 100vh;
    padding: 0px 0 50px;     /* top = header height */
    margin-left: 240px;        /* same as sidebar width */
}

.content-container {
    max-width: 1096px;
    margin: 0 auto;
    padding: 0 64px;
}

/* ===== PAGE CONTENT STYLES ===== */

.page-title {
    font-size: 36px;
    font-weight: 700;
    color: var(--yt-spec-text-primary);
    margin: 40px 0 8px;
    letter-spacing: -0.5px;
}

.page-subtitle {
    font-size: 14px;
    color: var(--yt-spec-text-secondary);
    margin-bottom: 32px;
}

.form-section {
    background: var(--yt-spec-general-background-b);
    border-radius: 16px;
    padding: 40px;
    margin-bottom: 24px;
    box-shadow: 0 1px 2px rgba(0,0,0,0.1);
}

.section-header {
    font-size: 18px;
    font-weight: 500;
    color: var(--yt-spec-text-primary);
    margin-bottom: 24px;
    padding-bottom: 16px;
    border-bottom: 1px solid var(--yt-spec-10-percent-layer);
}

.profile-upload-area {
    display: flex;
    align-items: flex-start;
    gap: 32px;
    padding: 24px 0;
}

.profile-preview {
    position: relative;
    flex-shrink: 0;
}

.profile-image {
    width: 160px;
    height: 160px;
    border-radius: 80px;
    object-fit: cover;
    background: linear-gradient(135deg, #f0f0f0 0%, #e0e0e0 100%);
    border: 4px solid #fff;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.profile-placeholder {
    width: 160px;
    height: 160px;
    border-radius: 80px;
    background: linear-gradient(135deg, #e8e8e8 0%, #d4d4d4 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 64px;
    color: #909090;
    border: 4px solid #fff;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.profile-upload-info {
    flex: 1;
    padding-top: 8px;
}

.profile-upload-title {
    font-size: 16px;
    font-weight: 500;
    color: var(--yt-spec-text-primary);
    margin-bottom: 8px;
}

.profile-upload-desc {
    font-size: 13px;
    color: var(--yt-spec-text-secondary);
    line-height: 1.8;
    margin-bottom: 16px;
}

.file-input-wrapper {
    position: relative;
    display: inline-block;
}

.upload-button {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 20px;
    background: var(--yt-spec-brand-button-background);
    color: #fff;
    border: none;
    border-radius: 24px;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.2s ease;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.upload-button:hover {
    background: #0552c0;
    box-shadow: 0 4px 8px rgba(0,0,0,0.15);
}

.upload-button:active {
    transform: scale(0.98);
}

.form-group {
    margin-bottom: 32px;
}

.form-group:last-child {
    margin-bottom: 0;
}

.form-label {
    display: block;
    font-size: 14px;
    font-weight: 500;
    color: var(--yt-spec-text-primary);
    margin-bottom: 8px;
}

.form-input,
.form-textarea {
    width: 100%;
    padding: 12px 16px;
    font-size: 14px;
    color: var(--yt-spec-text-primary);
    background: var(--yt-spec-general-background-b);
    border: 1px solid #d0d0d0;
    border-radius: 8px;
    transition: all 0.2s ease;
    font-family: 'Roboto', sans-serif;
}

.form-input:hover,
.form-textarea:hover {
    border-color: #909090;
}

.form-input:focus,
.form-textarea:focus {
    outline: none;
    border-color: var(--yt-spec-call-to-action);
    box-shadow: 0 0 0 4px var(--yt-spec-filled-button-focus-outline);
}

/* error class for duplicate/invalid name */
.form-input.error {
    border-color: #d93025;
}

.form-input.error:focus {
    box-shadow: 0 0 0 4px rgba(217, 48, 37, 0.2);
}

.form-textarea {
    min-height: 120px;
    resize: vertical;
}

.form-helper {
    display: block;
    font-size: 12px;
    color: var(--yt-spec-text-secondary);
    margin-top: 8px;
    line-height: 1.6;
}

.error-message {
    display: flex;
    align-items: center;
    gap: 6px;
    font-size: 12px;
    color: #d93025;
    margin-top: 8px;
    min-height: 16px;
}

.char-counter {
    text-align: right;
    font-size: 12px;
    color: var(--yt-spec-text-secondary);
    margin-top: 6px;
}

.alert-box {
    background: #fef7e0;
    border: 1px solid #f9dea7;
    border-radius: 8px;
    padding: 16px 20px;
    margin-bottom: 24px;
    font-size: 14px;
    color: #856404;
}

.form-actions {
    display: flex;
    gap: 16px;
    padding-top: 24px;
}

.btn-primary {
    padding: 11px 28px;
    background: var(--yt-spec-brand-button-background);
    color: #fff;
    border: none;
    border-radius: 24px;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.2s ease;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.btn-primary:hover {
    background: #0552c0;
    box-shadow: 0 4px 8px rgba(0,0,0,0.15);
}

.btn-secondary {
    padding: 11px 28px;
    background: transparent;
    color: var(--yt-spec-call-to-action);
    border: 1px solid #d0d0d0;
    border-radius: 24px;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    transition: all 0.2s ease;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
}

.btn-secondary:hover {
    background: var(--yt-spec-10-percent-layer);
    border-color: #909090;
}

input[type="file"] {
    display: none;
}

@media (max-width: 992px) {
    .sidebar {
        position: static;
        width: 100%;
        height: auto;
        border-right: none;
        border-bottom: 1px solid #e5e5e5;
    }

    .page-wrapper {
        margin-left: 0;
        padding-top: 24px;
    }
}

@media (max-width: 768px) {
    .content-container {
        padding: 0 24px;
    }
    
    .form-section {
        padding: 24px;
    }
    
    .profile-upload-area {
        flex-direction: column;
        gap: 20px;
    }
}
</style>
</head>
<body>

<%@ include file="header.jsp" %>

<!-- Sidebar from shared JSP -->
<jsp:include page="sidebar.jsp"></jsp:include>

<!-- Main content area -->
<div class="page-wrapper">
<div class="content-container">

<h1 class="page-title">
<c:choose>
    <c:when test="${channel != null}">Edit your channel</c:when>
    <c:otherwise>Create a channel</c:otherwise>
</c:choose>
</h1>
<p class="page-subtitle">
<c:choose>
    <c:when test="${channel != null}">Update your channel information and branding.</c:when>
    <c:otherwise>Set up your channel to start sharing content with the community.</c:otherwise>
</c:choose>
</p>

<c:if test="${not empty msg}">
    <div class="alert-box">${msg}</div>
</c:if>

<form action="${pageContext.request.contextPath}/user/channel"
      method="post"
      enctype="multipart/form-data">

    <input type="hidden" name="action" value="save"/>

    <c:if test="${channel != null}">
        <input type="hidden" name="id" value="${channel.id}"/>
    </c:if>

    <!-- Profile Picture Section -->
    <div class="form-section">
        <h2 class="section-header">Profile Picture</h2>
        <div class="profile-upload-area">
            <div class="profile-preview">
                <c:if test="${channel != null && channel.profile != null}">
                    <!-- fixed URL: /channel/profile -->
                    <img src="${pageContext.request.contextPath}/channel/profile?id=${channel.id}"
                         alt="Channel Photo"
                         class="profile-image">
                </c:if>
                <c:if test="${channel == null || channel.profile == null}">
                    <div class="profile-placeholder">📷</div>
                </c:if>
            </div>
            <div class="profile-upload-info">
                <div class="profile-upload-title">Choose a picture that represents your channel</div>
                <div class="profile-upload-desc">
                    Your profile picture will appear in comments, videos, and throughout the site. 
                    A clear, friendly photo helps viewers recognize your channel.
                </div>
                <div class="file-input-wrapper">
                    <label for="profile" class="upload-button">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor">
                            <path d="M9 16h6v-6h4l-7-7-7 7h4v6zm-4 2h14v2H5v-2z"/>
                        </svg>
                        <c:choose>
                            <c:when test="${channel != null && channel.profile != null}">Change picture</c:when>
                            <c:otherwise>Upload picture</c:otherwise>
                        </c:choose>
                    </label>
                    <input type="file" id="profile" name="profile" accept="image/*">
                </div>
                <span class="form-helper">
                    Recommended: 800 x 800px, PNG or JPG, max 2MB
                    <c:if test="${channel != null}"> • Leave blank to keep current photo</c:if>
                </span>
            </div>
        </div>
    </div>

    <!-- Channel Info Section -->
    <div class="form-section">
        <h2 class="section-header">Channel Information</h2>

        <div class="form-group">
            <label for="name" class="form-label">Channel Name *</label>
            <input type="text" 
                   class="form-input" 
                   id="name" 
                   name="name"
                   value="<c:out value='${channel != null ? channel.name : ""}'/>"
                   maxlength="100"
                   required>
            <div id="nameError" class="error-message"></div>
            <div class="char-counter">
                <span id="nameCount">0</span> / 100 characters
            </div>
        </div>

        <div class="form-group">
            <label for="description" class="form-label">Channel Description</label>
            <textarea class="form-textarea" 
                      id="description" 
                      name="description" 
                      maxlength="1000"><c:out value='${channel != null ? channel.description : ""}'/></textarea>
            <span class="form-helper">
                Share what your channel is about. Your description appears on your channel page and can help viewers understand your content.
            </span>
            <div class="char-counter">
                <span id="descCount">0</span> / 1000 characters
            </div>
        </div>

    </div>

    <!-- Action Buttons -->
    <div class="form-actions">
        <button type="submit" class="btn-primary">
            <c:choose>
                <c:when test="${channel != null}">Save Changes</c:when>
                <c:otherwise>Create Channel</c:otherwise>
            </c:choose>
        </button>

        <a href="${pageContext.request.contextPath}/user/channel" class="btn-secondary">
            Cancel
        </a>
    </div>

</form>

</div>
</div>

<script>
const nameInput = document.getElementById("name");
const nameError = document.getElementById("nameError");
const nameCount = document.getElementById("nameCount");
const descInput = document.getElementById("description");
const descCount = document.getElementById("descCount");
const channelIdInput = document.querySelector('input[name="id"]');
const ctxPath = '${pageContext.request.contextPath}';

let duplicateCheckTimer = null;

// ===== CHARACTER COUNTERS =====
function updateCharCount() {
    if (nameCount && nameInput) {
        nameCount.textContent = nameInput.value.length;
    }
    if (descCount && descInput) {
        descCount.textContent = descInput.value.length;
    }
}

if (nameInput) nameInput.addEventListener("input", updateCharCount);
if (descInput) descInput.addEventListener("input", updateCharCount);
updateCharCount();

// ===== NAME VALIDATION + DUPLICATE CHECK =====
function setNameError(msg) {
    nameInput.classList.add("error");
    nameError.innerHTML =
        '<svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor" style="flex-shrink:0;">' +
        '<path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z"/>' +
        '</svg>' +
        '<span>' + msg + '</span>';
}

function clearNameError() {
    nameInput.classList.remove("error");
    nameError.innerHTML = "";
}

function validateNameLive() {
    const value = nameInput.value.trim();

    clearNameError();

    if (value.length === 0) {
        setNameError("Channel name is required.");
        return false;
    }

    if (value.length < 3) {
        setNameError("Channel name must be at least 3 characters.");
        return false;
    }

    return true;
}

async function checkDuplicateName() {
    const value = nameInput.value.trim();

    if (!validateNameLive()) {
        return;
    }

    const params = new URLSearchParams();
    params.append("action", "checkName");
    params.append("name", value);
    if (channelIdInput && channelIdInput.value) {
        params.append("id", channelIdInput.value);
    }

    try {
        const res = await fetch(ctxPath + "/user/channel?" + params.toString(), {
            headers: { "Accept": "application/json" }
        });

        if (!res.ok) return;

        const data = await res.json();
        if (data.duplicate) {
            setNameError("This channel name is already taken. Please choose another.");
        } else {
            clearNameError();
        }
    } catch (e) {
        console.error("Error checking channel name:", e);
    }
}

if (nameInput) {
    nameInput.addEventListener("input", function () {
        validateNameLive();

        if (duplicateCheckTimer) {
            clearTimeout(duplicateCheckTimer);
        }
        duplicateCheckTimer = setTimeout(checkDuplicateName, 400);
    });

    nameInput.addEventListener("blur", checkDuplicateName);
}

// ===== PROFILE PICTURE LIVE PREVIEW =====
const profileInput = document.getElementById("profile");
const previewContainer = document.querySelector(".profile-preview");
let previewImg = document.querySelector(".profile-image");   // may be null on new channel
let placeholder = document.querySelector(".profile-placeholder");

if (profileInput && previewContainer) {
    profileInput.addEventListener("change", function () {
        const file = this.files && this.files[0];
        if (!file) {
            return;
        }

        // Optional client-side size check (2MB)
        const maxSize = 2 * 1024 * 1024; // 2MB
        if (file.size > maxSize) {
            alert("Image is too large. Max 2MB.");
            this.value = "";
            return;
        }

        const reader = new FileReader();
        reader.onload = function (e) {
            // if there is no image yet (new channel), create one
            if (!previewImg) {
                previewImg = document.createElement("img");
                previewImg.className = "profile-image";
                previewContainer.appendChild(previewImg);
            }

            previewImg.src = e.target.result;

            // hide placeholder if exists
            if (placeholder) {
                placeholder.style.display = "none";
            }
        };

        reader.readAsDataURL(file);
    });
}
</script>

</body>
</html>
