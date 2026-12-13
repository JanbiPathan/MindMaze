<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>MindMaze</title>
  <link rel="stylesheet" type="text/css" href="css/style1.css">
  <link rel="stylesheet" type="text/css" href="css/HFstyle.css">
</head>
<body>

  <!-- Header -->
  <header class="header">
    <div class="logo">🧠 MindMaze</div>
    <nav>
      <a href="index.jsp" class="active">Home</a>
      <a href="game">Games</a>
      <a href="#about">About</a>
      <% if (session.getAttribute("userId") != null) { %>
        <a href="profile">Profile</a>
        <% if ("admin".equalsIgnoreCase(String.valueOf(session.getAttribute("role")))) { %>
          <a href="adminDashboard">Admin</a>
        <% } %>
        <a href="logout">Logout</a>
      <% } else { %>
        <a href="login.jsp">Login</a>
      <% } %>
    </nav>
  </header>

  <!-- Video Section -->
  <section class="hero">
    <video autoplay loop muted playsinline class="bg-video">
      <source src="image/video.mp4" type="video/mp4">
    </video>
    <div class="overlay">
      <h1>MindMaze</h1>
      <p>To unlock your mind, play with the maze.</p>
    </div>
  </section>

  <!-- Puzzle Section -->
  <section class="game-section">
    <h2 class="section-title">Featured Games</h2>
    <div class="game-scroll">
      <a href="makeWords.jsp" style="text-decoration: none;">
        <div class="game-card" style="background-image: url('image/make word.png');"></div>
      </a>

      <a href="solvepuzzle.jsp" style="text-decoration: none;">
        <div class="game-card" style="background-image: url('image/solve puzzle.png');"></div>
      </a>

      <a href="memory3.html" style="text-decoration: none;">
        <div class="game-card" style="background-image: url('image/memory flip.png');">
          <h3>Memory Flip...</h3>
        </div>
      </a>

      <a href="mazerunner.jsp" style="text-decoration: none;">
        <div class="game-card" style="background-image: url('image/maze runner.png');"></div>
      </a>

      <a href="tic_tac_toe.jsp" style="text-decoration: none;">
        <div class="game-card" style="background-image: url('image/ox game.png');"></div>
      </a>

      <a href="sudoku.jsp" style="text-decoration: none;">
        <div class="game-card" style="background-image: url('image/sudoku.png');"></div>
      </a>
    </div>
  </section>

  <!-- About Section -->
  <section class="about" id="about">
    <h3>About MindMaze</h3>
    <p>MindMaze is your digital playground for brain-teasing fun.<br><br>
       We offer a curated collection of classic puzzles and logic games designed to<br><br>
       challenge your thinking and sharpen your mind.</p>
  </section>

  <!-- FOOTER -->
  <footer class="main-footer">
    <div class="footer-container">
      <div class="footer-about">
        <h3>MindMaze</h3>
        <p>Solve the puzzle and relax.</p>
      </div>
      <div class="footer-links">
        <h4>Quick Links</h4>
        <a href="game">Games</a> | <a href="login.jsp">Login</a>
      </div>
      <div class="footer-social">
        <h4>Follow Us</h4>
        <a href="#">Facebook</a> | <a href="#">Instagram</a> | <a href="#">Twitter</a>
      </div>
    </div>
    <div class="footer-bottom">
      <p>&copy; 2025 MindMaze. All Rights Reserved.</p>
    </div>
  </footer>

</body>
</html>
