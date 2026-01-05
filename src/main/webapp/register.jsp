<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create your YouTube Account</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">
<style>
:root {
--youtube-red: #FF0033;
--youtube-magenta: #E91E63;
--youtube-dark-red: #CC0029;
--text-primary: #0f0f0f;
--text-secondary: #606060;
--border-color: #e5e5e5;
--bg-primary: #ffffff;
--bg-secondary: #f9f9f9;
--focus-ring: rgba(255, 0, 51, 0.2);
--hover-bg: #f2f2f2;
}

* {
margin: 0;
padding: 0;
box-sizing: border-box;
}

body {
font-family: 'Roboto', Arial, sans-serif;
background-color: var(--bg-secondary);
min-height: 100vh;
padding: 32px 16px;
color: var(--text-primary);
}

.register-container {
max-width: 580px;
margin: 0 auto;
position: relative;
}

/* Enhanced Back Button - Positioned outside card */
.back-button {
display: inline-flex;
align-items: center;
gap: 10px;
border: 1.5px solid var(--border-color);
background: var(--bg-primary);
color: var(--text-primary);
font-size: 14px;
font-weight: 500;
cursor: pointer;
padding: 10px 20px;
margin-bottom: 24px;
border-radius: 24px;
transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
box-shadow: 0 2px 6px rgba(0, 0, 0, 0.06);
position: relative;
overflow: hidden;
}

.back-button::before {
content: '';
position: absolute;
top: 0;
left: 0;
width: 0;
height: 100%;
background: linear-gradient(135deg, var(--youtube-red) 0%, var(--youtube-magenta) 100%);
transition: width 0.4s cubic-bezier(0.4, 0, 0.2, 1);
z-index: 0;
}

.back-button:hover::before {
width: 100%;
}

.back-button span {
position: relative;
z-index: 1;
transition: color 0.3s ease;
}

.back-button:hover span {
color: white;
}

.back-button span.icon {
font-size: 20px;
line-height: 1;
font-weight: 700;
transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

.back-button:hover span.icon {
transform: translateX(-4px);
}

.back-button:hover {
border-color: var(--youtube-red);
box-shadow: 0 4px 12px rgba(255, 0, 51, 0.25);
transform: translateY(-1px);
}

.back-button:active {
transform: translateY(0);
box-shadow: 0 2px 6px rgba(255, 0, 51, 0.2);
}

.logo-section {
text-align: center;
margin-bottom: 32px;
animation: fadeInDown 0.6s ease-out;
}

@keyframes fadeInDown {
from {
opacity: 0;
transform: translateY(-20px);
}
to {
opacity: 1;
transform: translateY(0);
}
}

.youtube-logo {
display: inline-flex;
align-items: center;
font-size: 28px;
font-weight: 500;
color: var(--text-primary);
text-decoration: none;
gap: 8px;
transition: transform 0.3s ease;
}

.youtube-logo:hover {
transform: scale(1.02);
}

.youtube-icon {
background: linear-gradient(135deg, var(--youtube-red) 0%, var(--youtube-magenta) 100%);
color: white;
width: 48px;
height: 36px;
display: flex;
align-items: center;
justify-content: center;
border-radius: 8px;
font-weight: 700;
font-size: 20px;
box-shadow: 0 2px 8px rgba(255, 0, 51, 0.3);
}

.register-card {
background: var(--bg-primary);
border: 1px solid var(--border-color);
border-radius: 12px;
box-shadow: 0 1px 3px rgba(0,0,0,0.05);
padding: 48px 40px;
animation: fadeInUp 0.6s ease-out;
}

@keyframes fadeInUp {
from {
opacity: 0;
transform: translateY(20px);
}
to {
opacity: 1;
transform: translateY(0);
}
}

.register-header {
text-align: center;
margin-bottom: 36px;
}

.register-header h1 {
font-size: 28px;
font-weight: 500;
color: var(--text-primary);
margin-bottom: 8px;
letter-spacing: -0.5px;
}

.register-header p {
font-size: 15px;
color: var(--text-secondary);
font-weight: 400;
}

.alert-custom {
background: linear-gradient(135deg, #e3f2fd 0%, #f3e5f5 100%);
border: 1px solid rgba(33, 150, 243, 0.3);
border-radius: 8px;
padding: 14px 18px;
margin-bottom: 28px;
color: #1565c0;
font-size: 14px;
display: flex;
align-items: center;
gap: 12px;
animation: slideIn 0.4s ease-out;
}

@keyframes slideIn {
from {
opacity: 0;
transform: translateX(-10px);
}
to {
opacity: 1;
transform: translateX(0);
}
}

.alert-custom::before {
content: "ℹ️";
font-size: 18px;
}

.form-row-custom {
display: grid;
grid-template-columns: 1fr 1fr;
gap: 20px;
margin-bottom: 24px;
}

.form-group-custom {
margin-bottom: 24px;
position: relative;
}

.form-group-custom label {
display: block;
font-size: 14px;
font-weight: 500;
color: var(--text-primary);
margin-bottom: 8px;
transition: color 0.2s ease;
}

.form-control-custom {
width: 100%;
padding: 12px 14px;
font-size: 15px;
border: 1.5px solid var(--border-color);
border-radius: 8px;
outline: none;
transition: all 0.2s ease;
font-family: 'Roboto', Arial, sans-serif;
color: var(--text-primary);
background: var(--bg-primary);
}

.form-control-custom:focus {
border-color: var(--youtube-red);
box-shadow: 0 0 0 3px var(--focus-ring);
}

.form-control-custom:hover:not(:focus) {
border-color: var(--text-secondary);
background: var(--hover-bg);
}

.form-control-custom::placeholder {
color: #999;
font-weight: 300;
}

.input-group-custom {
position: relative;
display: flex;
}

.input-group-text-custom {
position: absolute;
left: 14px;
top: 50%;
transform: translateY(-50%);
color: var(--text-secondary);
font-size: 16px;
font-weight: 500;
pointer-events: none;
z-index: 1;
transition: color 0.2s ease;
}

.input-group-custom .form-control-custom {
padding-left: 36px;
}

.input-group-custom .form-control-custom:focus ~ .input-group-text-custom {
color: var(--youtube-red);
}

.form-text-custom {
font-size: 12px;
color: var(--text-secondary);
margin-top: 8px;
display: flex;
align-items: flex-start;
gap: 6px;
line-height: 1.4;
}

.form-text-custom::before {
content: "•";
color: var(--text-secondary);
font-size: 14px;
margin-top: -1px;
}

.file-upload-wrapper {
position: relative;
overflow: hidden;
display: inline-block;
width: 100%;
}

.file-upload-label {
display: flex;
align-items: center;
justify-content: center;
padding: 48px 24px;
border: 2px dashed var(--border-color);
border-radius: 12px;
cursor: pointer;
transition: all 0.3s ease;
background: linear-gradient(145deg, #fafafa 0%, #f5f5f5 100%);
}

.file-upload-label:hover {
border-color: var(--youtube-red);
background: linear-gradient(145deg, #fff5f5 0%, #ffe6eb 100%);
transform: scale(1.01);
}

.file-upload-label.active {
border-color: var(--youtube-red);
border-style: solid;
background: linear-gradient(145deg, #fff 0%, #fff5f5 100%);
}

.upload-icon {
width: 56px;
height: 56px;
margin: 0 auto 12px;
display: flex;
align-items: center;
justify-content: center;
background: linear-gradient(135deg, var(--youtube-red) 0%, var(--youtube-magenta) 100%);
border-radius: 50%;
color: white;
font-size: 24px;
transition: transform 0.3s ease;
}

.file-upload-label:hover .upload-icon {
transform: translateY(-4px);
}

.file-upload-text {
text-align: center;
}

.file-upload-text strong {
background: linear-gradient(135deg, var(--youtube-red) 0%, var(--youtube-magenta) 100%);
-webkit-background-clip: text;
-webkit-text-fill-color: transparent;
background-clip: text;
font-size: 15px;
font-weight: 500;
display: block;
margin-bottom: 4px;
}

.file-upload-text small {
display: block;
color: var(--text-secondary);
font-size: 13px;
}

.file-upload-wrapper input[type="file"] {
position: absolute;
left: -9999px;
}

.btn-actions {
display: flex;
justify-content: space-between;
align-items: center;
margin-top: 36px;
gap: 16px;
}

.btn-signin {
color: var(--youtube-red);
font-size: 14px;
font-weight: 500;
text-decoration: none;
padding: 10px 20px;
border-radius: 24px;
transition: all 0.2s ease;
border: none;
background: transparent;
}

.btn-signin:hover {
background: rgba(255, 0, 51, 0.08);
}

.btn-register {
background: linear-gradient(135deg, var(--youtube-red) 0%, var(--youtube-magenta) 100%);
color: white;
font-size: 14px;
font-weight: 500;
padding: 12px 40px;
border: none;
border-radius: 24px;
cursor: pointer;
transition: all 0.3s ease;
box-shadow: 0 2px 8px rgba(255, 0, 51, 0.3);
position: relative;
overflow: hidden;
}

.btn-register::before {
content: "";
position: absolute;
top: 0;
left: -100%;
width: 100%;
height: 100%;
background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
transition: left 0.5s ease;
}

.btn-register:hover::before {
left: 100%;
}

.btn-register:hover {
background: linear-gradient(135deg, var(--youtube-dark-red) 0%, #c2185b 100%);
box-shadow: 0 4px 12px rgba(255, 0, 51, 0.4);
transform: translateY(-2px);
}

.btn-register:active {
transform: translateY(0);
box-shadow: 0 2px 6px rgba(255, 0, 51, 0.3);
}

.divider-custom {
text-align: center;
margin: 32px 0;
color: var(--text-secondary);
font-size: 13px;
font-weight: 500;
position: relative;
text-transform: uppercase;
letter-spacing: 0.5px;
}

.divider-custom::before,
.divider-custom::after {
content: "";
position: absolute;
top: 50%;
width: 42%;
height: 1px;
background: linear-gradient(to right, transparent, var(--border-color), transparent);
}

.divider-custom::before {
left: 0;
}

.divider-custom::after {
right: 0;
}

.footer-text {
text-align: center;
margin-top: 28px;
font-size: 12px;
color: var(--text-secondary);
line-height: 1.5;
}

.footer-text a {
color: var(--youtube-red);
text-decoration: none;
font-weight: 500;
transition: opacity 0.2s ease;
}

.footer-text a:hover {
opacity: 0.8;
text-decoration: underline;
}

.password-strength {
margin-top: 8px;
height: 4px;
background: var(--border-color);
border-radius: 2px;
overflow: hidden;
display: none;
}

.password-strength-bar {
height: 100%;
width: 0%;
transition: all 0.3s ease;
border-radius: 2px;
}

.strength-weak {
width: 33%;
background: linear-gradient(90deg, #f44336, #ff5722);
}

.strength-medium {
width: 66%;
background: linear-gradient(90deg, #ff9800, #ffc107);
}

.strength-strong {
width: 100%;
background: linear-gradient(90deg, var(--youtube-red), var(--youtube-magenta));
}

@media (max-width: 576px) {
body {
padding: 24px 12px;
}

.back-button {
padding: 8px 16px;
font-size: 13px;
margin-bottom: 20px;
}

.back-button span.icon {
font-size: 18px;
}

.register-card {
padding: 32px 24px;
border-radius: 8px;
}

.register-header h1 {
font-size: 24px;
}

.form-row-custom {
grid-template-columns: 1fr;
gap: 24px;
}

.btn-actions {
flex-direction: column-reverse;
width: 100%;
}

.btn-register, .btn-signin {
width: 100%;
text-align: center;
}

.file-upload-label {
padding: 36px 20px;
}
}

@media (prefers-reduced-motion: reduce) {
* {
animation: none !important;
transition: none !important;
}
}
</style>
</head>
<body>

<div class="register-container">


<div class="logo-section">
<a href="${pageContext.request.contextPath}/" class="youtube-logo">
<span class="youtube-icon">▶</span>
<span>YouTube</span>
</a>
</div>
<!-- Back button positioned OUTSIDE card -->
<button type="button"
class="back-button"
onclick="window.location.href='${pageContext.request.contextPath}/login.jsp'"
aria-label="Go back to login page">
<span class="icon">←</span>
<span>Back to Login</span>
</button>
<div class="register-card">
<div class="register-header">
<h1>Create your YouTube Account</h1>
<p>Join millions of creators worldwide</p>
</div>

<c:if test="${not empty msg}">
<div class="alert-custom">
<c:out value="${msg}"/>
</div>
</c:if>

<form action="${pageContext.request.contextPath}/register"
method="post"
enctype="multipart/form-data"
id="registerForm">

<div class="form-row-custom">
<div class="form-group-custom">
<label for="firstName">First Name</label>
<input type="text"
id="firstName"
name="firstName"
class="form-control-custom"
placeholder="First"
required
autocomplete="given-name">
</div>

<div class="form-group-custom">
<label for="lastName">Last Name</label>
<input type="text"
id="lastName"
name="lastName"
class="form-control-custom"
placeholder="Last"
required
autocomplete="family-name">
</div>
</div>

<div class="form-group-custom">
<label for="username">Username (Channel Handle)</label>
<div class="input-group-custom">
<input type="text"
id="username"
name="username"
class="form-control-custom"
placeholder="yourchannel"
pattern="[a-zA-Z0-9_-]+"
title="Only letters, numbers, underscores and hyphens allowed"
required
autocomplete="username">
<span class="input-group-text-custom">@</span>
</div>
<small class="form-text-custom">
Your public channel handle. This will be your unique URL (youtube.com/@yourchannel)
</small>
</div>

<div class="form-group-custom">
<label for="email">Email</label>
<input type="email"
id="email"
name="email"
class="form-control-custom"
placeholder="youremail@example.com"
autocomplete="email"
required>
<small class="form-text-custom">
You'll use this email to sign in to your account
</small>
</div>

<div class="form-group-custom">
<label for="password">Password</label>
<input type="password"
id="password"
name="password"
class="form-control-custom"
placeholder="Create a strong password"
autocomplete="new-password"
minlength="8"
required>
<div class="password-strength" id="passwordStrength">
<div class="password-strength-bar" id="passwordStrengthBar"></div>
</div>
<small class="form-text-custom">
Use 8 or more characters with a mix of letters, numbers & symbols
</small>
</div>

<div class="form-group-custom">
<label>Profile Picture (Optional)</label>
<div class="file-upload-wrapper">
<label for="profile" class="file-upload-label" id="uploadLabel">
<div class="file-upload-text">
<div class="upload-icon">
<svg width="24" height="24" viewBox="0 0 24 24" fill="none"
stroke="currentColor" stroke-width="2.5">
<path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
<polyline points="17 8 12 3 7 8"></polyline>
<line x1="12" y1="3" x2="12" y2="15"></line>
</svg>
</div>
<div>
<strong>Choose a profile picture</strong>
<small>PNG, JPG or GIF up to 10MB</small>
</div>
</div>
</label>
<input type="file"
id="profile"
name="profile"
accept="image/*">
</div>
</div>

<div class="divider-custom">or</div>

<div class="btn-actions">
<a href="${pageContext.request.contextPath}/login.jsp" class="btn-signin">
Sign in instead
</a>
<button type="submit" class="btn-register">
Create Account
</button>
</div>
</form>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
// File upload preview with enhanced UX
const fileInput = document.getElementById('profile');
const uploadLabel = document.getElementById('uploadLabel');
const uploadLabelText = uploadLabel.querySelector('.file-upload-text');

fileInput.addEventListener('change', function(e) {
const file = e.target.files[0];
if (file) {
const fileName = file.name;
const fileSize = (file.size / 1024 / 1024).toFixed(2); // MB
uploadLabel.classList.add('active');
uploadLabelText.innerHTML = `
<div class="upload-icon" style="background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%);">
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
<path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
<polyline points="22 4 12 14.01 9 11.01"></polyline>
</svg>
</div>
<div>
<strong style="background: linear-gradient(135deg, #4caf50 0%, #8bc34a 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">${fileName}</strong>
<small>${fileSize} MB • Click to change</small>
</div>
`;
}
});

// Password strength indicator
const passwordInput = document.getElementById('password');
const passwordStrength = document.getElementById('passwordStrength');
const passwordStrengthBar = document.getElementById('passwordStrengthBar');

passwordInput.addEventListener('input', function(e) {
const password = e.target.value;

if (password.length === 0) {
passwordStrength.style.display = 'none';
return;
}

passwordStrength.style.display = 'block';

let strength = 0;
if (password.length >= 8) strength++;
if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
if (password.match(/[0-9]/)) strength++;
if (password.match(/[^a-zA-Z0-9]/)) strength++;

passwordStrengthBar.className = 'password-strength-bar';

if (strength <= 1) {
passwordStrengthBar.classList.add('strength-weak');
} else if (strength <= 3) {
passwordStrengthBar.classList.add('strength-medium');
} else {
passwordStrengthBar.classList.add('strength-strong');
}
});

// Form validation enhancement
const form = document.getElementById('registerForm');
form.addEventListener('submit', function(e) {
const username = document.getElementById('username').value;
const pattern = /^[a-zA-Z0-9_-]+$/;

if (!pattern.test(username)) {
e.preventDefault();
alert('Username can only contain letters, numbers, underscores, and hyphens');
document.getElementById('username').focus();
}
});

// Real-time username validation
const usernameInput = document.getElementById('username');
usernameInput.addEventListener('input', function(e) {
const value = e.target.value;
const validPattern = /^[a-zA-Z0-9_-]*$/;

if (!validPattern.test(value)) {
e.target.value = value.replace(/[^a-zA-Z0-9_-]/g, '');
}
});
</script>
</body>
</html>
