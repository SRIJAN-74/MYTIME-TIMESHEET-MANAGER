<%@ page import="model.TimeSheet" %>
<%@ page import="model.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Security check - redirect to login if user is not in session
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Timesheet Entry</title>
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
        .card-form .form-group { margin-bottom: 25px; }
        .card-form label { display: block; margin-bottom: 8px; font-weight: 600; }
        .card-form input { width: 100%; padding: 14px; border: 1px solid #ddd; border-radius: 8px; font-size: 1rem; }
        .button { padding: 12px 25px; border: none; border-radius: 8px; font-size: 1rem; font-weight: 600; cursor: pointer; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; transition: all 0.3s ease; }
        .button-primary { background: linear-gradient(135deg, var(--primary-color), var(--secondary-color)); color: white; }
        .button-secondary { background: transparent; color: var(--gray-color); border: 1px solid var(--gray-color); }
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
                <li><a href="profile.jsp"><i class="fas fa-user icon"></i> Profile</a></li>
                <li><a href="logout"><i class="fas fa-sign-out-alt icon"></i> Logout</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="main-header">
                <h1>Edit Timesheet Entry</h1>
            </div>
            <div class="content-body">
                <form action="edit" method="post" class="card-form">
                    <input type="hidden" name="index" value="${index}">
                    <div class="form-group">
                        <label for="date">Date</label>
                        <input type="date" id="date" name="date" value="${entry.date}" required>
                    </div>
                    <div class="form-group">
                        <label for="task">Task Description</label>
                        <input type="text" id="task" name="task" value="${entry.task}" required>
                    </div>
                    <div class="form-group">
                        <label for="hours">Hours Worked</label>
                        <input type="number" id="hours" name="hours" value="${entry.hours}" min="1" max="24" required>
                    </div>
                    <button type="submit" class="button button-primary">
                        <i class="fas fa-save"></i> Update Entry
                    </button>
                    <a href="view.jsp" class="button button-secondary">Cancel</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>