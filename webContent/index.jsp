<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Smart Rural Bus Schedule Management System</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<!-- HEADER -->
<header class="hero">
    <img src="img/hero bus.jpeg" class="hero-image" alt="Bus Hero">
    <div class="hero-overlay">
        <h1>
            Smart Rural Bus Schedule<br>Management System
        </h1>
        <p>Easy Search • Fast Travel • Better Connectivity</p>
        <a href="login.jsp" class="hero-button">Login</a>
    </div>
</header>
<!-- NAVIGATION -->
<nav class="navbar">
    <a href="index.jsp">🏠 Home</a>
    <a href="login.jsp">🔍 Search Bus</a>
    <a href="login.jsp">📅 Bus Schedules</a>
    <a href="login.jsp">🏘 Villages</a>
    <a href="#about">ℹ About Us</a>
    <a href="#contact">✉ Contact</a>
</nav>
<!-- MAIN CONTENT -->
<section class="welcome">
    <h2>Welcome to SRBSMS</h2>
    <p>
        Smart Rural Bus Schedule Management System
        helps passengers search rural bus routes,
        timings and available services easily.
    </p>
</section>
<!-- CARDS -->
<section class="feature-section">
    <div class="feature-card">
        <img src="img/bus services.jpeg" alt="Bus Services">
        <h3>🚌 Bus Services</h3>
        <p>Find available buses and their schedules.</p>
    </div>
    <div class="feature-card">
        <img src="img/routes.jpeg" alt="Rural Routes">
        <h3>🛣 Rural Routes</h3>
        <p>Search routes between rural villages and towns.</p>
    </div>
    <div class="feature-card">
        <img src="img/villages.jpeg" alt="Villages">
        <h3>🏘 Villages</h3>
        <p>Explore villages connected through bus services.</p>
    </div>
</section>
<!-- STATISTICS -->
<section class="stats">
    <div class="stat-card">
        <h2>10</h2>
        <p>Buses</p>
    </div>
    <div class="stat-card">
        <h2>10</h2>
        <p>Routes</p>
    </div>
    <div class="stat-card">
        <h2>15+</h2>
        <p>Villages</p>
    </div>
    <div class="stat-card">
        <h2>1000+</h2>
        <p>Happy Users</p>
    </div>
</section>
<!-- ABOUT & CONTACT BOXES -->
<div class="info-boxes-wrapper">
    <div id="about" class="info-card-box about-box">
        <h3>ℹ️ About SRBSMS</h3>
        <p>
            The Smart Rural Bus Schedule Management System is designed to manage 
            rural bus, route, village, and schedule information. Users can search 
            for buses based on source and destination easily.
        </p>
    </div>

    <div id="contact" class="info-card-box contact-box">
        <h3>📞 Contact</h3>
        <p class="org-title">Smart Rural Bus Schedule Management System</p>
        <p class="detail">📍 Tamil Nadu, India</p>
        <p class="detail">✉️ support@srbsms.com</p>
    </div>
</div>
<footer>
    © 2026 Smart Rural Bus Schedule Management System
</footer>
</body>
</html>