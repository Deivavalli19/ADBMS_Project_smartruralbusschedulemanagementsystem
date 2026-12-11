<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Map" %>
<%
    String role = (String) session.getAttribute("role");
    boolean isAdmin = "ADMIN".equalsIgnoreCase(role);
    Boolean busFound = (Boolean) request.getAttribute("busFound");
    boolean isFound = (busFound != null && busFound);
    List<Map<String, Object>> schedules = (List<Map<String, Object>>) request.getAttribute("scheduleList");
    String source = (String) request.getAttribute("source");
    String destination = (String) request.getAttribute("destination");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><%= isFound ? "Available Buses" : "No Buses Found" %> - SRBSMS</title>
<style>
    * { box-sizing: border-box; margin: 0; padding: 0; }
    body { font-family: Arial, sans-serif; background-color: #f4f7fa; color: #172b4d; }
    header { background-color: #064b80; color: white; padding: 18px; text-align: center; box-shadow: 0 2px 8px rgba(0,0,0,0.15); }
    .container { max-width: 860px; margin: 30px auto; padding: 0 15px; }
    .card { background: white; border-radius: 8px; padding: 25px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); }
    h2 { margin-bottom: 15px; }
    .title-found { color: #2e7d32; border-bottom: 2px solid #e8f5e9; padding-bottom: 8px; }
    .title-notfound { color: #c62828; border-bottom: 2px solid #ffebee; padding-bottom: 8px; }
    
    table { width: 100%; border-collapse: collapse; margin-top: 15px; margin-bottom: 20px; }
    th { background: #07538c; color: white; padding: 12px; text-align: left; font-size: 14px; }
    td { padding: 12px; border-bottom: 1px solid #ddd; font-size: 14px; }
    tr:hover { background-color: #f8fafc; }
    
    .msg-box { background: #fdf2f2; border-left: 4px solid #d32f2f; padding: 15px; margin-bottom: 20px; border-radius: 4px; line-height: 1.6; }
    .admin-msg-box { background: #fff8e1; border-left: 4px solid #fbc02d; padding: 15px; margin-bottom: 20px; border-radius: 4px; line-height: 1.6; }
    
    .btn-group { display: flex; gap: 10px; }
    .btn { display: inline-block; text-align: center; padding: 11px 20px; border-radius: 5px; text-decoration: none; font-weight: bold; font-size: 14px; }
    .btn-primary { background: #07538c; color: white; }
    .btn-secondary { background: #607d8b; color: white; }
    .btn-admin-add { background: #2e7d32; color: white; }
</style>
</head>
<body>

<header>
    <h1>Smart Rural Bus Schedule Management System</h1>
</header>

<div class="container">
    <div class="card">
        <% if (isFound && schedules != null && !schedules.isEmpty()) { %>
            <h2 class="title-found">🚌 Available Buses (<%= schedules.size() %> Daily Trips Found)</h2>
            <p><strong>Route:</strong> <%= schedules.get(0).get("source") %> &rarr; <%= schedules.get(0).get("destination") %> (Distance: <%= schedules.get(0).get("distance") %> KM)</p>

            <table>
                <thead>
                    <tr>
                        <th>Trip #</th>
                        <th>Bus No</th>
                        <th>Bus Name</th>
                        <th>Departure</th>
                        <th>Arrival</th>
                    </tr>
                </thead>
                <tbody>
                <% for (int i = 0; i < schedules.size(); i++) { 
                    Map<String, Object> item = schedules.get(i);
                %>
                    <tr>
                        <td><%= i + 1 %></td>
                        <td><strong><%= item.get("busNumber") %></strong></td>
                        <td><%= item.get("busName") %></td>
                        <td style="color: #07538c; font-weight: bold;"><%= item.get("departure") %></td>
                        <td style="color: #2e7d32; font-weight: bold;"><%= item.get("arrival") %></td>
                    </tr>
                <% } %>
                </tbody>
            </table>

            <div class="btn-group">
                <% if (isAdmin) { %>
                    <a href="admin-dashboard.jsp" class="btn btn-primary">Back to Admin Dashboard</a>
                <% } else { %>
                    <a href="user.html" class="btn btn-primary">Back to User Search</a>
                <% } %>
            </div>

        <% } else { %>
            <h2 class="title-notfound">⚠️ No Buses Found</h2>

            <% if (isAdmin) { %>
                <div class="admin-msg-box">
                    <strong>Admin Notice:</strong><br>
                    No schedules are registered in the database between 
                    <strong><%= source != null ? source : "selected source" %></strong> and 
                    <strong><%= destination != null ? destination : "selected destination" %></strong>.
                </div>
                <div class="btn-group">
                    <a href="admin-dashboard.jsp" class="btn btn-admin-add">➕ Add This Bus & Route Now</a>
                    <a href="admin-dashboard.jsp" class="btn btn-secondary">Back to Admin Dashboard</a>
                </div>
            <% } else { %>
                <div class="msg-box">
                    <strong>Dear Passenger,</strong><br>
                    No buses are currently scheduled between 
                    <strong><%= source != null ? source : "selected source" %></strong> and 
                    <strong><%= destination != null ? destination : "selected destination" %></strong>.<br>
                    Please verify the selected villages or visit the local bus depot.
                </div>
                <div class="btn-group">
                    <a href="user.html" class="btn btn-primary">Back to User Search</a>
                </div>
            <% } %>
        <% } %>
    </div>
</div>

</body>
</html>