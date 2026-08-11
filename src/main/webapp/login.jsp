<%-- 
    Document   : login
    Created on : 19 Aug 2025, 9:54:05?pm
    Author     : janbi
--%>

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
        <h2>Welcome Back ?</h2>
        <p class="subtitle">Login to continue your MindMaze journey</p>

        <form action="login" method="post">

            <label>Email</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required>

            <button type="submit" class="auth-btn">Login</button>
        </form>

        <p class="switch">Don't have an account? <a href="signup.jsp">Sign up</a></p>

        <% if (request.getAttribute("error") != null) { %>
            <p class="error"><%= request.getAttribute("error") %></p>
        <% } %>
    </div>
</div>

</body>
</html>

