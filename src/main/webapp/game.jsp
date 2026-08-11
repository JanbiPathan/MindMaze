

<%@ page import="java.util.List" %>
<%@ page import="com.mindmaze.GameModel" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>MindMaze | Games</title>
    <link rel="stylesheet" href="css/game.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
</head>

<body>

<!-- HEADER BAR -->
<header class="header">
    <h1 class="logo">? MindMaze Games Hub</h1>

    <nav class="nav-links">
        <a href="#" onclick="showSection('logic')">Logic</a>
        <a href="#" onclick="showSection('puzzle')">Puzzle</a>
        <a href="#" onclick="showSection('memory')">Memory</a>
        <a href="#" onclick="showSection('strategy')">Strategy</a>
        <a href="index.jsp">Home</a>
    </nav>
</header>

<%
    List<GameModel> games = (List<GameModel>) request.getAttribute("games");

    if (games == null) {
        games = new java.util.ArrayList<>();
    }
%>

<!-- ========== LOGIC CATEGORY ========== -->
<section class="section logic" id="logic">
    <h2 class="section-label">? Logic & Math</h2>
    <div class="game-slider">
        <%
            for (GameModel g : games) {
                if ("logic".equalsIgnoreCase(g.getCategory())) {
        %>
            <a href="<%= g.getFilePath() %>" class="game-card">
                <img src="<%= g.getImage() %>">
            </a>
        <%
                }
            }
        %>

        <!-- COMING SOON CARD -->
        <div class="game-card coming-soon">
            <div class="coming-text">COMING<br>SOON</div>
        </div>
    </div>
</section>

<!-- ========== PUZZLE CATEGORY ========== -->
<section class="section puzzle" id="puzzle">
    <h2 class="section-label">? Puzzle & Match</h2>
    <div class="game-slider">
        <%
            for (GameModel g : games) {
                if ("puzzle".equalsIgnoreCase(g.getCategory())) {
        %>
            <a href="<%= g.getFilePath() %>" class="game-card">
                <img src="<%= g.getImage() %>">
            </a>
        <%
                }
            }
        %>
    <!-- COMING SOON CARD -->
        <div class="game-card coming-soon">
            <div class="coming-text">COMING<br>SOON</div>
        </div>
    </div>
</section>

<!-- ========== MEMORY CATEGORY ========== -->
<section class="section memory" id="memory">
    <h2 class="section-label">? Memory</h2>
    <div class="game-slider">
        <%
            for (GameModel g : games) {
                if ("memory".equalsIgnoreCase(g.getCategory())) {
        %>
            <a href="<%= g.getFilePath() %>" class="game-card">
                <img src="<%= g.getImage() %>">
            </a>
        <%
                }
            }
        %>
    <!-- COMING SOON CARD -->
        <div class="game-card coming-soon">
            <div class="coming-text">COMING<br>SOON</div>
        </div>
    </div>
</section>

<!-- ========== STRATEGY CATEGORY ========== -->
<section class="section strategy" id="strategy">
    <h2 class="section-label">? Strategy</h2>
    <div class="game-slider">
        <%
            for (GameModel g : games) {
                if ("strategy".equalsIgnoreCase(g.getCategory())) {
        %>
            <a href="<%= g.getFilePath() %>" class="game-card">
                <img src="<%= g.getImage() %>">
            </a>
        <%
                }
            }
        %>
    <!-- COMING SOON CARD -->
        <div class="game-card coming-soon">
            <div class="coming-text">COMING<br>SOON</div>
        </div>
    </div>
</section>

<script>
function showSection(sectionName) {
    console.log("Scrolling to " + sectionName);
    const section = document.getElementById(sectionName);
    section.scrollIntoView({ behavior: 'smooth' });
}
</script>

</body>
</html>
