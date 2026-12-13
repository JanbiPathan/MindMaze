<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.mindmaze.util.SecurityUtil" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Signup | MindMaze</title>
    <link rel="stylesheet" href="css/loginS.css">
</head>
<body>

<div class="auth-container">
    <div class="auth-box">
        <h2>Create Account</h2>
        <p class="subtitle">Join MindMaze &amp; boost your brain skills</p>

        <form method="post" action="signup">
            <label>Username</label>
            <input type="text" name="username" placeholder="Choose a username" required>

            <label>Email</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Create password" required>

            <button type="submit" class="auth-btn">Sign Up</button>
        </form>

        <p class="switch">Already have an account? <a href="login.jsp">Login</a></p>

        <% if (request.getAttribute("error") != null) { %>
            <p class="error"><%= SecurityUtil.escapeHtml(request.getAttribute("error")) %></p>
        <% } %>
    </div>
</div>

</body>
</html>
