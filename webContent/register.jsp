<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - SRBSMS</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<header class="small-hero">
    <div class="small-overlay">
        <h1>Smart Rural Bus Schedule Management System</h1>
        <p>Create a New Passenger Account</p>
    </div>
</header>
<nav class="navbar">
    <a href="index.jsp">🏠 Home</a>
    <a href="login.jsp">🔑 Login</a>
    <a href="register.jsp" class="active">📝 Register</a>
    <a href="index.jsp#about">ℹ About Us</a>
    <a href="index.jsp#contact">✉ Contact</a>
</nav>
<div class="user-layout" style="justify-content: center; margin-top: 30px;">
    <div class="search-box" style="max-width: 420px; width: 100%;">
        <h2>Passenger Registration</h2>
        <% if (request.getParameter("error") != null) { %>
            <p style="color: red; margin-bottom: 12px; font-weight: bold;">
                <%= request.getParameter("error") %>
            </p>
        <% } %>
        <form action="register" method="post" onsubmit="return validateRegistration();">
            <label for="username">Username</label>
            <input type="text" name="username" id="username" placeholder="Choose a Username" required 
                   style="width: 100%; padding: 10px; margin: 6px 0 14px; border: 1px solid #ccc; border-radius: 4px;">
            <label for="email">Email Address</label>
            <input type="email" name="email" id="email" placeholder="example@srbsms.com" required 
                   style="width: 100%; padding: 10px; margin: 6px 0 14px; border: 1px solid #ccc; border-radius: 4px;">
            <label for="password">Password</label>
            <input type="password" name="password" id="password" placeholder="Create Password" required 
                   style="width: 100%; padding: 10px; margin: 6px 0 14px; border: 1px solid #ccc; border-radius: 4px;">
            <label for="confirmPassword">Confirm Password</label>
            <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Confirm Password" required 
                   style="width: 100%; padding: 10px; margin: 6px 0 20px; border: 1px solid #ccc; border-radius: 4px;">
            <button type="submit" style="width: 100%;">Create Account</button>
        </form>
        <p style="text-align: center; margin-top: 16px; font-size: 0.95rem;">
            Already have an account? <a href="login.jsp" style="color: #0b2239; font-weight: bold;">Sign In here</a>
        </p>
    </div>
</div>
<footer>
    © 2026 Smart Rural Bus Schedule Management System
</footer>
<script src="script.js"></script>
</body>
</html>