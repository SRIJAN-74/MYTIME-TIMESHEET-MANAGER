<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - TimeTrack</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --background-color: #f5f7fa;
            --card-background: #ffffff;
            --text-color: #2b2d42;
            --gray-color: #6c757d;
            --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            --border-radius: 12px;
        }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: var(--background-color);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .auth-container {
            width: 100%;
            max-width: 420px;
            padding: 40px;
            background: var(--card-background);
            border-radius: var(--border-radius);
            box-shadow: var(--card-shadow);
            text-align: center;
        }
        .auth-header {
            margin-bottom: 30px;
        }
        .auth-header .icon {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 10px;
        }
        .auth-header h1 {
            color: var(--text-color);
            font-size: 1.8rem;
        }
        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
        }
        .form-group input {
            width: 100%;
            padding: 14px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
        }
        .button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .button:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.4);
        }
        .auth-footer {
            margin-top: 20px;
            color: var(--gray-color);
        }
        .auth-footer a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
        }
        .message {
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            margin-top: 20px;
            font-weight: 500;
        }
        .message.error { color: #721c24; background: #f8d7da; border: 1px solid #f5c6cb; }
        .message.success { color: #155724; background: #d4edda; border: 1px solid #c3e6cb; }
    </style>
</head>
<body>
    <div class="auth-container">
        <div class="auth-header">
            <div class="icon"><i class="fas fa-calendar-check"></i></div>
            <h1>Welcome to TimeTrack</h1>
        </div>
        <form action="login" method="post">
            <div class="form-group">
                <label for="username">Email</label>
                <input type="text" id="username" name="username" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="button"><i class="fas fa-sign-in-alt"></i> Login</button>
        </form>
        <div class="auth-footer">
            <p>Don't have an account? <a href="signup.jsp">Sign up</a></p>
        </div>
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <div class="message error"><%= error %></div>
        <%
            }
            String signupSuccess = request.getParameter("signup");
            if ("success".equals(signupSuccess)) {
        %>
            <div class="message success">Registration successful! Please log in.</div>
        <%
            }
        %>
    </div>
</body>
</html>
