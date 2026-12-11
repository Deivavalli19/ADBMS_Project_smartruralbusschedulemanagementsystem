<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, srbsms.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registered Users - SRBSMS</title>
<style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body { font-family: Arial, sans-serif; background-color: #f0f4f8; color: #172b4d; }
    header { background-color: #064b80; color: white; padding: 16px 30px; display: flex; justify-content: space-between; align-items: center; }
    header h1 { font-size: 20px; }
    nav a { color: white; text-decoration: none; margin-left: 15px; font-size: 14px; font-weight: bold; }
    .container { max-width: 900px; margin: 30px auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.06); }
    h2 { margin-bottom: 20px; color: #064b80; }
    table { width: 100%; border-collapse: collapse; margin-top: 10px; }
    th { background: #07538c; color: white; padding: 12px; text-align: left; }
    td { padding: 12px; border-bottom: 1px solid #ddd; }
    tr:hover { background-color: #f8fafc; }
    .badge { padding: 4px 8px; border-radius: 4px; font-size: 12px; font-weight: bold; background: #e2e8f0; color: #333; }
    .badge-admin { background: #dcfce7; color: #166534; }
    .back-btn { display: inline-block; margin-top: 20px; padding: 10px 18px; background: #064b80; color: white; text-decoration: none; border-radius: 5px; font-weight: bold; }
</style>
</head>
<body>

<header>
    <h1>Smart Rural Bus Schedule Management System</h1>
    <nav>
        <a href="admin-dashboard.jsp">Dashboard</a>
        <a href="home.jsp">Home</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>👥 Registered Users List</h2>

    <table>
        <thead>
            <tr>
                <th>User ID</th>
                <th>Username</th>
                <th>Email</th>
                <th>Role</th>
            </tr>
        </thead>
        <tbody>
        <%
            try (Connection con = DatabaseConnection.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT User_ID, User_Name, Email, Role FROM `User`")) {
                boolean hasUsers = false;
                while (rs.next()) {
                    hasUsers = true;
                    String role = rs.getString("Role");
        %>
            <tr>
                <td><%= rs.getInt("User_ID") %></td>
                <td><strong><%= rs.getString("User_Name") %></strong></td>
                <td><%= rs.getString("Email") %></td>
                <td>
                    <span class="badge <%= "ADMIN".equalsIgnoreCase(role) ? "badge-admin" : "" %>">
                        <%= role %>
                    </span>
                </td>
            </tr>
        <%
                }
                if (!hasUsers) {
        %>
            <tr>
                <td colspan="4" style="text-align: center; color: #777;">No registered users found.</td>
            </tr>
        <%
                }
            } catch (Exception e) {
        %>
            <tr>
                <td colspan="4" style="color: red;">Error: <%= e.getMessage() %></td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <a href="admin-dashboard.jsp" class="back-btn">← Back to Dashboard</a>
</div>

</body>
</html>