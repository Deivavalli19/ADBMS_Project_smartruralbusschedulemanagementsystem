<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Bus</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<header class="small-hero">
    <img src="img/hero bus.jpeg" alt="Bus Banner">
    <div class="small-overlay">
        <h1>Smart Rural Bus Schedule Management System</h1>
        <p>Easy Search • Fast Travel • Better Connectivity</p>
    </div>
</header>
<nav class="navbar">
    <a href="home.jsp" class="active">🏠 Home</a>
    <a href="home.jsp">🔍 Search Bus</a>
    <a href="home.jsp">📅 Bus Schedules</a>
    <a href="logout">🚪 Logout</a>
</nav>
<div class="user-layout">
    <div class="search-box">
        <h2>🚌 Search Bus</h2>
        <form action="searchBus" method="post" onsubmit="return validateSearch();">
            <label for="source">Source</label>
            <select name="source" id="source" required>
                <option value="">Select Source</option>
<option value="Pennagaram">Pennagaram</option>
<option value="Palacode">Palacode</option>
<option value="Harur">Harur</option>
<option value="Mettur">Mettur</option>
<option value="Attur">Attur</option>
<option value="Pollachi">Pollachi</option>
<option value="Bhavani">Bhavani</option>
<option value="Rasipuram">Rasipuram</option>
<option value="Hosur">Hosur</option>
<option value="Dharapuram">Dharapuram</option>
<option value="Dharmapuri">Dharmapuri</option>
<option value="Salem">Salem</option>
            </select>
            <label for="destination">Destination</label>
            <select name="destination" id="destination" required>
            <option value="">Select Destination</option>
            <option value="Pennagaram">Pennagaram</option>
            <option value="Palacode">Palacode</option>
            <option value="Harur">Harur</option>
            <option value="Mettur">Mettur</option>
            <option value="Attur">Attur</option>
            <option value="Pollachi">Pollachi</option>
            <option value="Bhavani">Bhavani</option>
            <option value="Rasipuram">Rasipuram</option>
            <option value="Hosur">Hosur</option>
            <option value="Dharmapuri">Dharmapuri</option>
            <option value="Dharapuram">Dharapuram</option>
            <option value="Salem">Salem</option>
            </select>
            <label for="travelDate">Date</label>
            <input type="date" name="travelDate" id="travelDate">
            <button type="submit">🔍 Search Bus</button>
        </form>
    </div>
    <div class="information-box">
        <h2>Available Bus Routes</h2>
        <img src="img/routes.jpeg" class="content-image" alt="Rural Road">
        <h3>Travel easily through Tamil Nadu</h3>
        <p>Search rural buses by selecting your source and destination.</p>
        <div class="mini-stats">
            <div><b>10</b><span>Buses</span></div>
            <div><b>10</b><span>Routes</span></div>
            <div><b>15</b><span>Villages</span></div>
        </div>
    </div>
</div>
<footer>
    © 2026 Smart Rural Bus Schedule Management System
</footer>
<script src="script.js"></script>
</body>
</html>