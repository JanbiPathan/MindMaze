<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | MindMaze</title>
    <link rel="stylesheet" href="css/loginS.css">
</head>
<body>

<div class="auth-container">
    <div class="auth-box">
        <h2>Welcome Back</h2>
        <p class="subtitle">Login to continue your MindMaze journey</p>

        <% if ("1".equals(request.getParameter("success"))) { %>
            <p style="color:#00e676;">Account created! Please login.</p>
        <% } %>

        <form action="login" method="post">

            <label>Email</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>

            <button type="submit" class="auth-btn">Login</button>
        </form>

        <p class="switch">Don't have an account? <a href="signup.jsp">Sign up</a></p>

        <% if (request.getAttribute("error") != null) { %>
            <p class="error"><%= SecurityUtil.escapeHtml(request.getAttribute("error")) %></p>
        <% } %>
    </div>
</div>

</body>
</html>
