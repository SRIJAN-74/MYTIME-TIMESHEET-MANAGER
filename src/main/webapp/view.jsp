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
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Timesheets</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --background-color: #f5f7fa;
            --sidebar-bg: #2b2d42;
            --sidebar-text: #edf2f4;
            --sidebar-active: #4361ee;
            --card-background: #ffffff;
            --text-color: #2b2d42;
            --gray-color: #6c757d;
            --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            --border-radius: 12px;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--background-color);
            color: var(--text-color);
        }

        .app-layout {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Styles */
        .sidebar {
            width: 260px;
            background-color: var(--sidebar-bg);
            color: var(--sidebar-text);
            display: flex;
            flex-direction: column;
            padding: 20px;
            position: fixed;
            height: 100%;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            padding: 20px 0;
            margin-bottom: 30px;
            border-bottom: 1px solid #4a4e69;
        }

        .sidebar-header .icon {
            font-size: 2rem;
            margin-right: 15px;
        }

        .sidebar-header h2 {
            font-size: 1.5rem;
        }

        .sidebar-menu {
            list-style: none;
            flex-grow: 1;
        }

        .sidebar-menu li a {
            display: flex;
            align-items: center;
            padding: 15px 10px;
            color: var(--sidebar-text);
            text-decoration: none;
            border-radius: 8px;
            margin-bottom: 10px;
            transition: all 0.3s ease;
        }

        .sidebar-menu li a:hover,
        .sidebar-menu li a.active {
            background-color: var(--sidebar-active);
        }

        .sidebar-menu li a .icon {
            margin-right: 15px;
            width: 20px;
            text-align: center;
        }

        /* Main Content Styles */
        .main-content {
            flex-grow: 1;
            margin-left: 260px; /* Same as sidebar width */
            padding: 40px;
        }

        .main-header {
            margin-bottom: 30px;
        }

        .main-header h1 {
            font-size: 2.5rem;
            color: var(--text-color);
        }

        .content-body {
            background: var(--card-background);
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--card-shadow);
        }

        /* Common Component Styles */
        .button {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
        }

        .button-primary {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
        }

        .button-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.4);
        }

        .button-secondary {
            background: #6c757d;
            color: white;
        }

        /* Form Styles */
        .card-form .form-group {
            margin-bottom: 25px;
        }
        .card-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
        }
        .card-form input {
            width: 100%;
            padding: 14px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
        }

        /* Table Styles */
        .styled-table {
            width: 100%;
            border-collapse: collapse;
        }
        .styled-table th, .styled-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        .styled-table thead th {
            background-color: var(--primary-color);
            color: white;
        }
        .styled-table tbody tr:hover {
            background-color: #f1f1f1;
        }
        .styled-table .actions-links a {
            text-decoration: none;
            margin-right: 15px;
            font-weight: 600;
        }
        .styled-table .actions-links .edit { color: #ffc107; }
        .styled-table .actions-links .delete { color: #dc3545; }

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
                <li><a href="view.jsp" class="active"><i class="fas fa-list icon"></i> View Timesheets</a></li>
                <li><a href="dashboard.jsp"><i class="fas fa-chart-line icon"></i> Dashboard</a></li>
                <li><a href="profile.jsp"><i class="fas fa-user icon"></i> Profile</a></li>
                <li><a href="logout"><i class="fas fa-sign-out-alt icon"></i> Logout</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="main-header">
                <h1>Your Timesheets</h1>
            </div>
            <div class="content-body">
                <table class="styled-table">
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Task</th>
                            <th>Hours</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        if (userTimesheets != null && !userTimesheets.isEmpty()) {
                            for (int i = 0; i < userTimesheets.size(); i++) {
                                TimeSheet ts = userTimesheets.get(i);
                    %>
                        <tr>
                            <td><%= ts.getDate() %></td>
                            <td><%= ts.getTask() %></td>
                            <td><%= ts.getHours() %></td>
                            <td class="actions-links">
                                <a href="edit?index=<%= i %>" class="edit"><i class="fas fa-edit"></i> Edit</a>
                                <a href="delete?index=<%= i %>" class="delete" onclick="return confirm('Are you sure?');"><i class="fas fa-trash"></i> Delete</a>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="4" style="text-align: center;">No entries found.</td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
