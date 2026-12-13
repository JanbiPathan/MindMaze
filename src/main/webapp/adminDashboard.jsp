<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | MindMaze</title>
    <link rel="stylesheet" href="css/admin.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
</head>

<body>

    <%@ include file="adminSidebar.jsp" %>

    <main class="main-content">
        <header>
            <h1>Admin Dashboard</h1>
            <p>Welcome Admin, Control your platform</p>
        </header>

        <section class="cards">
            <div class="card">
                <h3>Total Users</h3>
                <p><%= request.getAttribute("totalUsers") == null ? 0 : request.getAttribute("totalUsers") %></p>
            </div>

            <div class="card">
                <h3>Games Uploaded</h3>
                <p><%= request.getAttribute("totalGames") == null ? 0 : request.getAttribute("totalGames") %></p>
            </div>

            <div class="card">
                <h3>Active Players</h3>
                <p><%= request.getAttribute("activePlayers") == null ? 0 : request.getAttribute("activePlayers") %></p>
            </div>

            <div class="card">
                <h3>Reports</h3>
                <p><%= request.getAttribute("totalReports") == null ? 0 : request.getAttribute("totalReports") %></p>
            </div>
        </section>
    </main>

</body>
</html>
