<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<div class="sidebar" id="sidebar">
    <ul class="nav flex-column">
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin">
                <i class="bi bi-house-door"></i> Dashboard
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link ${fn:contains(currentUri, '/admin/videos') ? 'active' : ''}"
               href="${pageContext.request.contextPath}/admin/videos">
                <i class="bi bi-play-btn"></i> Content
            </a>
        </li>
        <!-- <li class="nav-item">
            <a class="nav-link" href="#analytics">
                <i class="bi bi-bar-chart"></i> Analytics
            </a>
        </li> -->
        <!-- <li class="nav-item">
            <a class="nav-link" href="#comments">
                <i class="bi bi-chat-left-text"></i> Comments
            </a>
        </li> -->
        <!-- <li class="nav-item">
            <a class="nav-link" href="#subtitles">
                <i class="bi bi-badge-cc"></i> Subtitles
            </a>
        </li> -->
    </ul>
    
    <hr class="sidebar-divider">
    
    <ul class="nav flex-column">
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                <i class="bi bi-people"></i> Users
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/channels">
                <i class="bi bi-collection-play"></i> Channels
            </a>
        </li>
        <!-- NEW: Video Categories -->
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories">
                <i class="bi bi-tags"></i> Video Categories
            </a>
        </li>
       <!--  <li class="nav-item">
            <a class="nav-link" href="#reports">
                <i class="bi bi-file-earmark-bar-graph"></i> Reports
            </a>
        </li> -->
    </ul>
    
    <hr class="sidebar-divider">
    
    <!-- <ul class="nav flex-column">
        <li class="nav-item">
            <a class="nav-link" href="#settings">
                <i class="bi bi-gear"></i> Settings
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="#feedback">
                <i class="bi bi-chat-square-dots"></i> Send Feedback
            </a>
        </li>
    </ul> -->
</div>

</body>
</html>