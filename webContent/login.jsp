<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - SRBSMS</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<header class="small-hero">
    <div class="small-overlay">
        <h1>Smart Rural Bus Schedule Management System</h1>
        <p>Login to Access Passenger & Admin Services</p>
    </div>
</header>
<nav class="navbar">
    <a href="index.jsp">🏠 Home</a>
    <a href="login.jsp" class="active">🔑 Login</a>
    <a href="register.jsp">📝 Register</a>
    <a href="index.jsp#about">ℹ About Us</a>
    <a href="index.jsp#contact">✉ Contact</a>
</nav>
<div class="user-layout" style="justify-content: center; margin-top: 40px;">
    <div class="search-box" style="max-width: 400px; width: 100%;">
        <h2>User / Admin Login</h2>
        <% if (request.getParameter("error") != null) { %>
            <p style="color: red; margin-bottom: 12px; font-weight: bold; text-align: center;">
                <%= request.getParameter("error") %>
            </p>
        <% } %>
        <% if (request.getParameter("success") != null) { %>
            <p style="color: green; margin-bottom: 12px; font-weight: bold; text-align: center;">
                <%= request.getParameter("success") %>
            </p>
        <% } %>
        <form action="login" method="post" onsubmit="return validateLogin();">
            <label for="username">Username</label>
            <input type="text" name="username" id="username" placeholder="Enter Username" required 
                   style="width: 100%; padding: 10px; margin: 8px 0 16px; border: 1px solid #ccc; border-radius: 4px;">
            <label for="password">Password</label>
            <input type="password" name="password" id="password" placeholder="Enter Password" required 
                   style="width: 100%; padding: 10px; margin: 8px 0 20px; border: 1px solid #ccc; border-radius: 4px;">
            <button type="submit" style="width: 100%;">Sign In</button>
        </form>
        <p style="text-align: center; margin-top: 18px; font-size: 0.95rem;">
            New passenger? <a href="register.jsp" style="color: #0b2239; font-weight: bold; text-decoration: underline;">Register here</a>
        </p>
    </div>
</div>
<footer>
    © 2026 Smart Rural Bus Schedule Management System
</footer>
<script src="script.js"></script>
</body>
</html>