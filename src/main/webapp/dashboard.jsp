<%@ page import="datastore.DataStore" %>
<%@ page import="model.TimeSheet" %>
<%@ page import="model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.stream.Collectors" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Security Check
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // --- Prepare data for the charts ---
    List<TimeSheet> userTimesheets = DataStore.TIMESHEETS.get(user.getUsername());
    String taskLabels = "[]";
    String taskData = "[]";
    boolean hasData = false;

    if (userTimesheets != null && !userTimesheets.isEmpty()) {
        hasData = true;
        // Aggregate hours per task for the pie chart
        Map<String, Integer> hoursByTask = userTimesheets.stream()
                .collect(Collectors.groupingBy(
                        TimeSheet::getTask,
                        Collectors.summingInt(TimeSheet::getHours)
                ));

        // ROBUSTLY build JSON arrays to prevent JavaScript errors
        StringBuilder labelsBuilder = new StringBuilder("[");
        StringBuilder dataBuilder = new StringBuilder("[");
        boolean first = true;
        for (Map.Entry<String, Integer> entry : hoursByTask.entrySet()) {
            if (!first) {
                labelsBuilder.append(",");
                dataBuilder.append(",");
            }
            // Escape quotes and other special characters in task names
            String escapedTask = entry.getKey().replace("'", "\\'").replace("\"", "\\\"");
            labelsBuilder.append("'").append(escapedTask).append("'");
            dataBuilder.append(entry.getValue());
            first = false;
        }
        labelsBuilder.append("]");
        dataBuilder.append("]");

        taskLabels = labelsBuilder.toString();
        taskData = dataBuilder.toString();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - <%= user.getUsername() %></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
        .chart-wrapper { /* NEW: Wrapper to constrain chart size */
            position: relative;
            max-width: 600px;
            margin: auto;
        }
        .no-data-message { color: #6c757d; font-size: 1.2em; padding: 50px; text-align: center; }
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
                <li><a href="dashboard.jsp" class="active"><i class="fas fa-chart-line icon"></i> Dashboard</a></li>
                <li><a href="goals.jsp"><i class="fas fa-bullseye icon"></i> Goals</a></li>
                <li><a href="profile.jsp"><i class="fas fa-user icon"></i> Profile</a></li>
                <li><a href="logout"><i class="fas fa-sign-out-alt icon"></i> Logout</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="main-header">
                <h1>Dashboard</h1>
            </div>
            <div class="content-body">
                <h2 style="text-align: center; margin-bottom: 20px;">Hours per Task</h2>
                <% if (hasData) { %>
                    <div class="chart-wrapper">
                        <canvas id="tasksPieChart"></canvas>
                    </div>
                <% } else { %>
                    <div class="no-data-message">
                        <i class="fas fa-info-circle"></i> No timesheet data available to display. Please add some entries first.
                    </div>
                <% } %>
            </div>
        </div>
    </div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const canvas = document.getElementById('tasksPieChart');
        if (canvas) {
            const ctx = canvas.getContext('2d');
            // Data is now correctly formatted as valid JavaScript arrays
            const taskLabels = <%= taskLabels %>;
            const taskData = <%= taskData %>;

            new Chart(ctx, {
                type: 'pie',
                data: {
                    labels: taskLabels,
                    datasets: [{
                        label: 'Hours Worked',
                        data: taskData,
                        backgroundColor: [
                            'rgba(255, 99, 132, 0.8)', 'rgba(54, 162, 235, 0.8)',
                            'rgba(255, 206, 86, 0.8)', 'rgba(75, 192, 192, 0.8)',
                            'rgba(153, 102, 255, 0.8)', 'rgba(255, 159, 64, 0.8)'
                        ],
                        borderColor: 'rgba(255, 255, 255, 1)',
                        borderWidth: 2
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true, // This helps with sizing
                    plugins: {
                        legend: {
                            position: 'top',
                        },
                        title: {
                            display: true,
                            text: 'Distribution of Hours by Task'
                        }
                    }
                }
            });
        }
    });
</script>
</body>
</html>
