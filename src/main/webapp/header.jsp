<link rel="stylesheet" type="text/css" href="css/HFstyle.css">
<!-- HEADER -->
<header class="main-header">
    <div class="container nav-container">
        <div class="logo">
            <span>🧠 MindMaze</span>
        </div>
        <nav class="nav-links">
            <a href="index.jsp" class="active">Home</a>
            <a href="game">Games</a>
            <a href="index.jsp#about">About</a>
            <% if (session.getAttribute("userId") != null) { %>
                <a href="profile">Profile</a>
                <a href="logout" class="btn-login">Logout</a>
            <% } else { %>
                <a href="login.jsp" class="btn-login">Login</a>
            <% } %>
        </nav>
    </div>
</header>
