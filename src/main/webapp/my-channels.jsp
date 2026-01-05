<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Channels</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet"/>

    <style>
        body {
            background-color: #f9f9f9;
            font-family: 'Roboto', Arial, sans-serif;
        }

        .page-title {
            font-size: 24px;
            font-weight: 500;
        }

        .channel-card {
            background-color: #fff;
            border-radius: 16px;
            border: 1px solid #e5e5e5;
            padding: 16px 20px;
            margin-bottom: 20px;
        }

        .channel-avatar {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            overflow: hidden;
            margin-right: 16px;
            flex-shrink: 0;
        }

        .channel-avatar img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .status-pill {
            border-radius: 999px;
            padding: 4px 12px;
            font-size: 13px;
            border: 1px solid transparent;
        }

        .status-active {
            background-color: #e6f4ea;
            color: #137333;
            border-color: #c6e9c0;
        }

        .status-deactivated {
            background-color: #fff3cd;
            color: #856404;
            border-color: #ffeeba;
        }
    </style>
</head>
<body>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="page-title">My Channels</h3>

        <a href="${pageContext.request.contextPath}/channel-create"
           class="btn btn-info text-white rounded-pill px-4">
            <span class="me-2">+</span> Create Channel
        </a>
    </div>

    <hr/>

    <c:if test="${empty myChannels}">
        <p>You have no channels yet.</p>
    </c:if>

    <c:forEach var="ch" items="${myChannels}">
        <div class="channel-card">
            <div class="d-flex">
                <!-- Avatar -->
                <div class="channel-avatar">
                    <img src="${pageContext.request.contextPath}/channel/profile?id=${ch.id}"
                         alt="${ch.name}"
                         onerror="this.style.display='none'; this.parentElement.style.background='#ddd';">
                </div>

                <!-- Info -->
                <div class="flex-grow-1">
                    <div class="d-flex justify-content-between">
                        <div>
                            <a href="${pageContext.request.contextPath}/channel?id=${ch.id}"
                               class="fw-semibold text-decoration-none">
                                ${ch.name}
                            </a>
                            <div class="text-muted small mt-1">
                                <i class="bi bi-calendar-event me-1"></i>
                                ${ch.createdAt}
                            </div>
                        </div>

                        <!-- 🔹 STATUS PILL (JS will change text & color based on data-deactivated) -->
                        <div>
                            <span class="status-pill status-active"
                                  data-deactivated="${ch.deactivate}">
                                Active
                            </span>
                        </div>
                    </div>

                    <div class="mt-2 text-muted">
                        ${ch.description}
                    </div>

                    <hr class="my-3"/>

                    <!-- Buttons -->
                    <div class="d-flex justify-content-end gap-2">
                        <a href="${pageContext.request.contextPath}/channel-edit?id=${ch.id}"
                           class="btn btn-outline-secondary btn-sm rounded-pill px-3">
                            Edit
                        </a>

                        <form action="${pageContext.request.contextPath}/channel-deactivate"
                              method="post" class="d-inline-block">
                            <input type="hidden" name="channelId" value="${ch.id}">
                            <!-- 1 = deactivate, 0 = reactivate; value updated with JS -->
                            <input type="hidden" name="deactivate"
                                   value="${ch.deactivate ? 0 : 1}">
                            <button type="submit"
                                    class="btn btn-outline-danger btn-sm rounded-pill px-3">
                                Delete
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const pills = document.querySelectorAll('.status-pill');

        pills.forEach(function (pill) {
            const raw = (pill.getAttribute('data-deactivated') || '').toString().toLowerCase();
            const isDeactivated = (raw === 'true' || raw === '1');

            if (isDeactivated) {
                pill.classList.remove('status-active');
                pill.classList.add('status-deactivated');
                pill.textContent = 'Deactivated';
            } else {
                pill.classList.remove('status-deactivated');
                pill.classList.add('status-active');
                pill.textContent = 'Active';
            }
        });
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
