<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, srbsms.DatabaseConnection" %>
<%
    int totalUsers = 0;
    int totalBuses = 0;
    int totalRoutes = 0;
    int totalSchedules = 0;

    String currentAdminUser = (String) session.getAttribute("user");
    if (currentAdminUser == null) {
        currentAdminUser = "Admin";
    }

    try (Connection con = DatabaseConnection.getConnection()) {
        if (con != null) {
            try (Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM `User`")) {
                if (rs.next()) totalUsers = rs.getInt(1);
            }
            try (Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM `Bus`")) {
                if (rs.next()) totalBuses = rs.getInt(1);
            }
            try (Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM `Route`")) {
                if (rs.next()) totalRoutes = rs.getInt(1);
            }
            try (Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM `Schedule`")) {
                if (rs.next()) totalSchedules = rs.getInt(1);
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard - SRBSMS</title>
<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f4f8;
        color: #172b4d;
    }
    header {
        background-color: #064b80;
        color: white;
        padding: 16px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 8px rgba(0,0,0,0.15);
    }
    header h1 {
        font-size: 20px;
    }
    nav {
        display: flex;
        align-items: center;
        gap: 16px;
    }
    nav a {
        color: white;
        text-decoration: none;
        font-size: 14px;
        font-weight: bold;
    }
    nav a:hover {
        text-decoration: underline;
    }
    .profile-pill {
        background: #0b609f;
        padding: 6px 14px;
        border-radius: 20px;
        cursor: pointer;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        font-size: 14px;
        font-weight: bold;
    }
    .profile-pill:hover {
        background: #0e72bd;
    }
    .wrapper {
        max-width: 1050px;
        margin: 30px auto;
        padding: 0 15px;
    }
    .page-title {
        color: #064b80;
        margin-bottom: 20px;
        font-size: 24px;
    }

    /* CLICKABLE STATS CARDS */
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }
    .stat-card {
        background: white;
        border-radius: 8px;
        padding: 20px;
        display: flex;
        align-items: center;
        gap: 15px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.06);
        border-left: 5px solid #07538c;
        cursor: pointer;
        transition: transform 0.2s, box-shadow 0.2s;
    }
    .stat-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
    }
    .stat-card.users { border-left-color: #e67e22; }
    .stat-card.buses { border-left-color: #27ae60; }
    .stat-card.routes { border-left-color: #2980b9; }
    .stat-card.schedules { border-left-color: #8e44ad; }
    .stat-icon {
        font-size: 32px;
    }
    .stat-info h4 {
        font-size: 13px;
        color: #666;
        text-transform: uppercase;
        margin-bottom: 5px;
    }
    .stat-info p {
        font-size: 22px;
        font-weight: bold;
        color: #222;
    }

    /* FORMS & SECTIONS */
    .card {
        background: white;
        border-radius: 8px;
        padding: 25px;
        margin-bottom: 25px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.06);
    }
    .card h3 {
        margin-bottom: 18px;
        color: #064b80;
        font-size: 18px;
        border-bottom: 2px solid #eef2f5;
        padding-bottom: 8px;
    }
    .form-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 15px;
        margin-bottom: 15px;
    }
    .form-field {
        display: flex;
        flex-direction: column;
    }
    label {
        font-weight: bold;
        font-size: 13px;
        margin-bottom: 6px;
        color: #333;
    }
    input, select {
        width: 100%;
        padding: 11px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
        background-color: #fff;
    }
    input:focus, select:focus {
        border-color: #064b80;
        outline: none;
    }
    .btn {
        width: 100%;
        padding: 13px;
        border: none;
        border-radius: 5px;
        color: white;
        font-size: 15px;
        font-weight: bold;
        cursor: pointer;
        transition: background-color 0.2s;
    }
    .btn-search {
        background-color: #07538c;
    }
    .btn-search:hover {
        background-color: #053b63;
    }
    .btn-add {
        background-color: #27ae60;
    }
    .btn-add:hover {
        background-color: #1e8449;
    }

    .alert-success {
        background-color: #d4edda;
        color: #155724;
        padding: 12px;
        border-radius: 5px;
        margin-bottom: 20px;
        font-weight: bold;
    }
    .alert-error {
        background-color: #f8d7da;
        color: #721c24;
        padding: 12px;
        border-radius: 5px;
        margin-bottom: 20px;
        font-weight: bold;
    }

    /* PROFILE MODAL */
    .modal-overlay {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.5);
        justify-content: center;
        align-items: center;
        z-index: 1000;
    }
    .modal-box {
        background: white;
        width: 400px;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        position: relative;
    }
    .modal-header {
        font-size: 18px;
        color: #064b80;
        margin-bottom: 15px;
        border-bottom: 1px solid #eee;
        padding-bottom: 8px;
    }
    .profile-info p {
        margin: 10px 0;
        font-size: 14px;
        color: #444;
    }
    .close-btn {
        position: absolute;
        top: 15px;
        right: 15px;
        font-size: 20px;
        border: none;
        background: none;
        cursor: pointer;
        color: #999;
    }
    .close-btn:hover { color: #333; }

    footer {
        background: #064b80;
        color: white;
        text-align: center;
        padding: 18px;
        font-size: 14px;
        margin-top: 40px;
    }
</style>
</head>
<body>

<header>
    <h1>Smart Rural Bus Schedule Management System</h1>
    <nav>
        <a href="home.jsp">Home</a>
        <a href="admin-dashboard.jsp">Dashboard</a>
        <a href="user.html">User Search</a>
        <span class="profile-pill" onclick="openProfile()">👤 <%= currentAdminUser %> (Profile)</span>
        <a href="logout">Logout</a>
    </nav>
</header>

<div class="wrapper">
    <h2 class="page-title">Admin Dashboard</h2>

    <% if (request.getParameter("success") != null) { %>
        <div class="alert-success">✓ <%= request.getParameter("success") %></div>
    <% } %>
    <% if (request.getParameter("error") != null) { %>
        <div class="alert-error">✕ <%= request.getParameter("error") %></div>
    <% } %>

    <!-- 1. DASHBOARD CLICKABLE METRICS -->
    <div class="stats-grid">
        <div class="stat-card users" onclick="location.href='manage-users.jsp'" title="Click to view all registered users">
            <div class="stat-icon">👥</div>
            <div class="stat-info">
                <h4>Registered Users</h4>
                <p><%= totalUsers %> &rarr;</p>
            </div>
        </div>

        <div class="stat-card buses" onclick="location.href='view-buses.jsp'" title="Click to view all buses">
            <div class="stat-icon">🚌</div>
            <div class="stat-info">
                <h4>Total Buses</h4>
                <p><%= totalBuses %> &rarr;</p>
            </div>
        </div>

        <div class="stat-card routes" onclick="location.href='view-routes.jsp'" title="Click to view all routes">
            <div class="stat-icon">🛣️</div>
            <div class="stat-info">
                <h4>Active Routes</h4>
                <p><%= totalRoutes %> &rarr;</p>
            </div>
        </div>

        <div class="stat-card schedules" onclick="location.href='view-schedules.jsp'" title="Click to view all schedules">
            <div class="stat-icon">📅</div>
            <div class="stat-info">
                <h4>Schedules</h4>
                <p><%= totalSchedules %> &rarr;</p>
            </div>
        </div>
    </div>

    <!-- 2. SEARCH BUS SCHEDULE -->
    <div class="card">
        <h3>🔍 Search Bus Schedule</h3>
        <form action="searchBus" method="post">
            <div class="form-grid">
                <div class="form-field">
                    <label for="src">Source Village</label>
                    <select name="source" id="src" required>
                        <option value="">-- Select Source --</option>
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
                    </select>
                </div>
                <div class="form-field">
                    <label for="dest">Destination Village</label>
                    <select name="destination" id="dest" required>
                        <option value="">-- Select Destination --</option>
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
                </div>
            </div>
            <button type="submit" class="btn btn-search">Search Bus</button>
        </form>
    </div>

    <!-- 3. ADD BUS, ROUTE & SCHEDULE DIRECTLY -->
    <div class="card">
        <h3>➕ Add Bus, Route & Schedule Directly</h3>
        <form action="adminAction" method="post">
            <input type="hidden" name="action" value="addCompleteSchedule">

            <div class="form-grid">
                <div class="form-field">
                    <label>Bus ID</label>
                    <input type="number" name="busId" placeholder="e.g. 102" required>
                </div>
                <div class="form-field">
                    <label>Bus Number</label>
                    <input type="text" name="busNumber" placeholder="e.g. TN29A1002" required>
                </div>
                <div class="form-field">
                    <label>Bus Name</label>
                    <input type="text" name="busName" placeholder="e.g. Dharmapuri Express" required>
                </div>
            </div>

            <div class="form-grid">
                <div class="form-field">
                    <label>Source</label>
                    <input type="text" name="source" placeholder="e.g. Pennagaram" required>
                </div>
                <div class="form-field">
                    <label>Destination</label>
                    <input type="text" name="destination" placeholder="e.g. Palacode" required>
                </div>
                <div class="form-field">
                    <label>Distance (KM)</label>
                    <input type="number" step="0.1" name="distance" placeholder="e.g. 25.5" required>
                </div>
            </div>

            <div class="form-grid" style="grid-template-columns: 1fr 1fr;">
                <div class="form-field">
                    <label>Departure Time</label>
                    <input type="text" name="departure" placeholder="06:00:00 or 06:00 AM" required>
                </div>
                <div class="form-field">
                    <label>Arrival Time</label>
                    <input type="text" name="arrival" placeholder="06:45:00 or 06:45 AM" required>
                </div>
            </div>

            <button type="submit" class="btn btn-add">Save Bus Schedule to Database</button>
        </form>
    </div>
</div>

<!-- VIEW PROFILE MODAL -->
<div id="profileModal" class="modal-overlay">
    <div class="modal-box">
        <button class="close-btn" onclick="closeProfile()">&times;</button>
        <div class="modal-header">
            <h3>👤 Admin Profile</h3>
        </div>
        <div class="profile-info">
            <p><strong>Username:</strong> <%= currentAdminUser %></p>
            <p><strong>Role:</strong> Administrator</p>
            <p><strong>System:</strong> SRBSMS Management Portal</p>
            <p><strong>Status:</strong> <span style="color: green; font-weight: bold;">Active</span></p>
        </div>
        <button class="btn btn-search" onclick="closeProfile()" style="margin-top: 15px;">Close</button>
    </div>
</div>

<footer>
    © 2026 Smart Rural Bus Schedule Management System
</footer>

<script>
function openProfile() {
    document.getElementById('profileModal').style.display = 'flex';
}
function closeProfile() {
    document.getElementById('profileModal').style.display = 'none';
}
window.onclick = function(event) {
    var modal = document.getElementById('profileModal');
    if (event.target === modal) {
        modal.style.display = 'none';
    }
}
</script>

</body>
</html>