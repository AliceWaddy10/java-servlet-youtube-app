<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Channels</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5f7fb;
            font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        }
        .channel-card {
            border-radius: 18px;
            border: 1px solid #d0e0ff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.03);
        }
        .channel-avatar {
            width: 56px;
            height: 56px;
            border-radius: 50%;
            object-fit: cover;
            background: #eee;
        }
        .channel-title {
            font-weight: 600;
            font-size: 1.05rem;
            text-decoration: none;
            color: #1565c0;
        }
        .channel-title:hover {
            text-decoration: underline;
        }
        .channel-date {
            font-size: 0.8rem;
            color: #757575;
        }
        .channel-status-pill {
            min-width: 110px;
            border-radius: 40px;
            font-size: 0.85rem;
        }
        .channel-action-btn {
            min-width: 90px;
            border-radius: 40px;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>

<div class="container py-4">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="mb-0">My Channels</h3>
        <!-- UPDATED: link goes to /user/channel?action=new and has id for JS -->
        <a href="${pageContext.request.contextPath}/user/channel?action=new"
           class="btn btn-info text-white rounded-pill px-4"
           id="btnCreateChannel"
           data-create-url="${pageContext.request.contextPath}/user/channel?action=new">
            <i class="bi bi-plus-circle me-1"></i> Create Channel
        </a>
    </div>

    <c:if test="${not empty msg}">
        <div class="alert alert-info">${msg}</div>
    </c:if>

    <c:if test="${empty channels}">
        <div class="alert alert-warning">You don't have any channels yet.</div>
    </c:if>

    <c:if test="${not empty channels}">
        <div class="row g-3">
            <c:forEach var="ch" items="${channels}">
                <div class="col-12 col-md-6">
                    <div class="card channel-card">
                        <div class="card-body">

                            <!-- TOP: avatar + name + date (JS will format) -->
                            <div class="d-flex align-items-center mb-2">
                                <c:choose>
                                    <c:when test="${ch.profile ne null}">
                                        <img src="${pageContext.request.contextPath}/channel/profile?id=${ch.id}"
                                             alt="Channel avatar"
                                             class="channel-avatar me-3">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="channel-avatar me-3 d-flex align-items-center justify-content-center"
                                             style="background: #ffe0f0; color:#c2185b; font-weight:600;">
                                            <!-- simple fallback initial -->
                                            <c:out value="${empty ch.name ? 'C' : ch.name.substring(0,1)}"/>
                                        </div>
                                    </c:otherwise>
                                </c:choose>

                                <div>
                                    <a href="${pageContext.request.contextPath}/watch?channelId=${ch.id}"
                                       class="channel-title">
                                        ${ch.name}
                                    </a>
                                    <!-- RAW TIMESTAMP ONLY IN data-created; JS fills the text -->
                                    <div class="channel-date channel-created-at"
                                         data-created="${ch.createdAt}">
                                    </div>
                                </div>
                            </div>

                            <!-- DESCRIPTION -->
                            <p class="mb-3" style="font-size:0.9rem; color:#555;">
                                <c:out value="${ch.description}" />
                            </p>

                            <hr class="mt-0 mb-3"/>

                            <!-- BOTTOM: status + actions -->
                            <div class="d-flex justify-content-between align-items-center">
                                <!-- STATUS PILL (JS changes text & color) -->
                                <div>
                                    <button type="button"
                                            class="btn btn-sm channel-status-pill"
                                            data-deactivated="${ch.deactivate}">
                                        <!-- default text; will be overwritten -->
                                        Active
                                    </button>
                                </div>

                                <div class="d-flex gap-2">
                                    <a href="${pageContext.request.contextPath}/channel-edit?id=${ch.id}"
                                       class="btn btn-sm btn-outline-secondary channel-action-btn">
                                        <i class="bi bi-pencil me-1"></i> Edit
                                    </a>

                                    <form action="${pageContext.request.contextPath}/channel-delete"
                                          method="post"
                                          onsubmit="return confirm('Delete this channel?');">
                                        <input type="hidden" name="channelId" value="${ch.id}">
                                        <button type="submit"
                                                class="btn btn-sm btn-outline-danger channel-action-btn">
                                            <i class="bi bi-trash me-1"></i> Delete
                                        </button>
                                    </form>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>

</div>

<!-- MAX CHANNEL LIMIT MODAL -->
<div class="modal fade" id="channelLimitModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header bg-warning">
                <h5 class="modal-title">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                    Channel limit reached
                </h5>
                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal"
                        aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>You can have only <strong>2 channels</strong> per account.</p>
                <p class="mb-0">
                    Please delete one of your existing channels if you want to create a new one.
                </p>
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

<!-- Bootstrap JS (needed for modal) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Format "2025-12-02 22:47:54.0" -> "02 - 12 - 2025 (10:47 PM)"
    function formatDateTime(raw) {
        if (!raw) return "";

        let s = raw.toString().trim();

        // strip fractional seconds, e.g. ".0"
        const dotIndex = s.indexOf(".");
        if (dotIndex !== -1) {
            s = s.substring(0, dotIndex);
        }

        // expect "YYYY-MM-DD HH:MM:SS"
        const parts = s.split(" ");
        if (parts.length !== 2) {
            return raw; // fallback
        }

        const datePart = parts[0]; // "2025-12-02"
        const timePart = parts[1]; // "22:47:54"

        const datePieces = datePart.split("-");
        if (datePieces.length !== 3) {
            return raw;
        }
        const year  = datePieces[0];
        const month = datePieces[1];
        const day   = datePieces[2];

        const timePieces = timePart.split(":");
        if (timePieces.length < 2) {
            return raw;
        }
        let hour24   = parseInt(timePieces[0], 10);
        const minute = timePieces[1];

        if (isNaN(hour24)) {
            return raw;
        }

        const ampm   = hour24 >= 12 ? "PM" : "AM";
        let hour12   = hour24 % 12;
        if (hour12 === 0) hour12 = 12;

        const hhStr  = String(hour12).padStart(2, "0");
        const mmStr  = String(parseInt(minute, 10)).padStart(2, "0");

        return `${day.padStart(2,"0")} - ${month.padStart(2,"0")} - ${year} (${hhStr}:${mmStr} ${ampm})`;
    }

    document.addEventListener("DOMContentLoaded", function () {
        // 1) Date formatting
        document.querySelectorAll(".channel-created-at").forEach(function (el) {
            const raw = el.getAttribute("data-created");
            el.textContent = formatDateTime(raw);
        });

        // 2) Status formatting
        document.querySelectorAll(".channel-status-pill").forEach(function (btn) {
            const raw = (btn.getAttribute("data-deactivated") || "").toString().toLowerCase();
            const isDeactivated = (raw === "true" || raw === "1");

            btn.classList.remove("btn-outline-success", "btn-outline-warning", "btn-success", "btn-warning");

            if (isDeactivated) {
                btn.classList.add("btn-outline-warning");
                btn.innerHTML = '<i class="bi bi-slash-circle me-1"></i> Deactivated';
            } else {
                btn.classList.add("btn-outline-success");
                btn.innerHTML = '<i class="bi bi-check-circle me-1"></i> Active';
            }
        });

        // 3) Channel create button limit (max 2 channels)
        const maxChannels = 2;
        const channelCount = ${empty channels ? 0 : fn:length(channels)};
        const createBtn = document.getElementById("btnCreateChannel");

        if (createBtn) {
            createBtn.addEventListener("click", function (e) {
                if (channelCount >= maxChannels) {
                    e.preventDefault();
                    const modalEl = document.getElementById("channelLimitModal");
                    if (modalEl && typeof bootstrap !== "undefined") {
                        const m = new bootstrap.Modal(modalEl);
                        m.show();
                    } else {
                        // fallback: normal alert if Bootstrap not available
                        alert("You can have only " + maxChannels + " channels.");
                    }
                } else {
                    // if under limit, go to create page normally
                    const url = createBtn.getAttribute("data-create-url") || createBtn.getAttribute("href");
                    if (url) {
                        window.location.href = url;
                    }
                }
            });
        }
    });
</script>

</body>
</html>
