<%@ page import="datastore.DataStore" %>
<%@ page import="model.TimeSheet" %>
<%@ page import="model.User" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(user.getUsername());
    int totalHours = 0;
    int totalTasks = 0;
    double averageHours = 0.0;
    if (userTimesheets != null) {
        totalTasks = userTimesheets.size();
        for (TimeSheet ts : userTimesheets) {
            totalHours += ts.getHours();
        }
        if (totalTasks > 0) {
            averageHours = (double) totalHours / totalTasks;
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Profile</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --primary-color: #4361ee; --secondary-color: #3f37c9; --background-color: #f5f7fa; --sidebar-bg: #2b2d42; --sidebar-text: #edf2f4; --sidebar-active: #4361ee; --card-background: #ffffff; --text-color: #2b2d42; --gray-color: #6c757d; --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.1); --border-radius: 12px; }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background-color: var(--background-color); color: var(--text-color); }
        .app-layout { display: flex; min-height: 100vh; }
        .sidebar { width: 260px; background-color: var(--sidebar-bg); color: var(--sidebar-text); display: flex; flex-direction: column; padding: 20px; position: fixed; height: 100%; }
        .sidebar-header { display: flex; align-items: center; padding: 20px 0; margin-bottom: 30px; border-bottom: 1px solid #4a4e69; }
        .sidebar-header .icon { font-size: 2rem; margin-right: 15px; }
        .sidebar-header h2 { font-size: 1.5rem; }
        .sidebar-menu { list-style: none; flex-grow: 1; }
        .sidebar-menu li a { display: flex; align-items: center; padding: 15px 10px; color: var(--sidebar-text); text-decoration: none; border-radius: 8px; margin-bottom: 10px; transition: all 0.3s ease; }
        .sidebar-menu li a:hover, .sidebar-menu li a.active { background-color: var(--sidebar-active); }
        .sidebar-menu li a .icon { margin-right: 15px; width: 20px; text-align: center; }
        .main-content { flex-grow: 1; margin-left: 260px; padding: 40px; }
        .main-header { margin-bottom: 30px; }
        .main-header h1 { font-size: 2.5rem; color: var(--text-color); }
        .content-body { background: var(--card-background); padding: 30px; border-radius: var(--border-radius); box-shadow: var(--card-shadow); }
        .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; }
        .stat-card { background: #f8f9fa; padding: 20px; text-align: center; border-radius: 8px; }
        .stat-card .icon { font-size: 2em; color: var(--primary-color); margin-bottom: 10px; }
        .stat-card h3 { margin: 0; font-size: 2.5em; }
        .stat-card p { margin: 0; color: var(--gray-color); }
    </style>
</head>
<body>
    <div class="app-layout">
        <div class="sidebar">
            <div class="sidebar-header">
                <div class="icon"><i class="fas fa-calendar-check"></i></div>
                <h2>TimeTrack</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="index.jsp"><i class="fas fa-plus icon"></i> Add Entry</a></li>
                <li><a href="view.jsp"><i class="fas fa-list icon"></i> View Timesheets</a></li>
                <li><a href="dashboard.jsp"><i class="fas fa-chart-line icon"></i> Dashboard</a></li>
                <li><a href="goals.jsp"><i class="fas fa-bullseye icon"></i> Goals</a></li>
                <li><a href="profile.jsp" class="active"><i class="fas fa-user icon"></i> Profile</a></li>
                <li><a href="logout"><i class="fas fa-sign-out-alt icon"></i> Logout</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="main-header">
                <h1>User Profile & Summary</h1>
            </div>
            <div class="content-body">
                <div class="stats">
                    <div class="stat-card">
                        <div class="icon"><i class="fas fa-tasks"></i></div>
                        <h3><%= totalTasks %></h3>
                        <p>Total Tasks</p>
                    </div>
                    <div class="stat-card">
                        <div class="icon"><i class="fas fa-clock"></i></div>
                        <h3><%= totalHours %></h3>
                        <p>Total Hours</p>
                    </div>
                    <div class="stat-card">
                        <div class="icon"><i class="fas fa-chart-pie"></i></div>
                        <h3><%= String.format("%.2f", averageHours) %></h3>
                        <p>Avg Hours/Task</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>