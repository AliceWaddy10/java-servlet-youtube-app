<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Categories - YouTube Clone</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Roboto', Arial, sans-serif; }
        body { background-color:#f9f9f9; }
        header {
            display:flex; justify-content:space-between; align-items:center;
            padding:0 16px; height:56px; background-color:#fff;
            position:sticky; top:0; z-index:100;
            box-shadow:0 1px 2px rgba(0,0,0,0.1);
        }
        .logo-container { display:flex; align-items:center; cursor:pointer; }
        .logo { display:flex; align-items:center; color:#ff0000; font-size:20px; font-weight:bold; }
        .logo i { margin-right:5px; }
        .search-container { display:flex; align-items:center; flex:0 1 728px; margin:0 40px; }
        .search-container input {
            height:40px; padding:0 12px; border:1px solid #ccc;
            border-radius:2px 0 0 2px; flex:1; font-size:16px;
        }
        .search-container button {
            height:40px; padding:0 20px; border:1px solid #ccc;
            border-left:none; background-color:#f8f8f8;
            border-radius:0 2px 2px 0; cursor:pointer;
        }
        .user-actions { display:flex; align-items:center; }
        .user-actions i { margin-left:24px; font-size:18px; cursor:pointer; }
        .user-avatar {
            width:32px; height:32px; border-radius:50%;
            background-color:#ff0000; margin-left:24px;
            cursor:pointer; display:flex; align-items:center;
            justify-content:center; color:#fff; font-size:14px;
            text-transform:uppercase; font-weight:500; overflow:hidden;
        }
        .user-avatar img {
            width:100%; height:100%; object-fit:cover; border-radius:50%; display:block;
        }

        .main-container { max-width:1200px; margin:24px auto; padding:0 24px; }
        .page-title { font-size:22px; font-weight:500; margin-bottom:12px; }
        .page-subtitle { font-size:14px; color:#606060; margin-bottom:24px; }

        .category-grid {
            display:grid;
            grid-template-columns:repeat(auto-fill, minmax(150px, 1fr));
            gap:16px;
        }
        .category-card {
            background-color:#fff;
            border-radius:12px;
            padding:16px;
            box-shadow:0 1px 2px rgba(0,0,0,0.1);
            cursor:pointer;
            text-align:center;
            transition:transform 0.15s ease, box-shadow 0.15s ease;
        }
        .category-card:hover {
            transform:translateY(-2px);
            box-shadow:0 3px 6px rgba(0,0,0,0.15);
        }
        .category-name {
            font-size:16px;
            font-weight:500;
        }

        @media (max-width:600px){
            .search-container input { display:none; }
            .search-container button { background:none; border:none; padding:0 10px; }
        }
    </style>
</head>
<body>
<header>
    <div class="logo-container"
         onclick="location.href='${pageContext.request.contextPath}/video-list'">
        <div class="logo">
            <i class="fab fa-youtube"></i>
            YouTube
        </div>
    </div>

    <div class="search-container">
        <input type="text" placeholder="Search">
        <button><i class="fas fa-search"></i></button>
    </div>

    <div class="user-actions">
        <a href="${pageContext.request.contextPath}/user/channel">
            <i class="fas fa-video"></i>
        </a>
        <i class="fas fa-bell"></i>

        <div class="user-avatar">
            <c:choose>
                <c:when test="${not empty loginuser}">
                    <img src="${pageContext.request.contextPath}/user/profile-image?id=${loginuser.userId}"
                         alt="Profile"
                         onerror="this.style.display='none'; this.parentElement.textContent='${fn:substring(loginuser.firstName,0,1)}';">
                </c:when>
                <c:otherwise>U</c:otherwise>
            </c:choose>
        </div>
    </div>
</header>

<div class="main-container">
    <div class="page-title">Categories</div>
    <div class="page-subtitle">Browse videos by category</div>

    <div class="category-grid">
        <c:if test="${empty categories}">
            <p>No categories available.</p>
        </c:if>

        <c:forEach var="c" items="${categories}">
            <!-- for now just link to video-list with categoryId; you can later make a dedicated servlet -->
            <a href="${pageContext.request.contextPath}/video-list?categoryId=${c.id}"
               style="text-decoration:none;color:inherit;">
                <div class="category-card">
                    <div class="category-name">${c.name}</div>
                </div>
            </a>
        </c:forEach>
    </div>
</div>

</body>
</html>
