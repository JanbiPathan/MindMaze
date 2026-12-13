<%-- 
    Document   : tic_tac_toe
    Created on : 27 Nov 2025, 4:41:41 pm
    Author     : janbi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>MindMaze | Tic Tac Toe</title>
  <link rel="stylesheet" href="css/game.css">
  <link rel="stylesheet" href="css/tictactoe.css">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>

<header class="header">
  <h1 class="logo">🎮 MindMaze Games Hub</h1>
  <nav class="nav-links">
    <a href="game">Back to Games</a>
  </nav>
</header>

<main class="ttt-container">
  <h2 class="title">OX Cross Game (Tic Tac Toe)</h2>
  <p class="subtitle">X starts the game — take turns and try to win!</p>

  <div class="scoreboard">
    <div>X: <span id="scoreX">0</span></div>
    <div>O: <span id="scoreO">0</span></div>
    <div>Draw: <span id="draws">0</span></div>
  </div>

  <div id="board" class="board">
    <div class="cell" data-index="0"></div>
    <div class="cell" data-index="1"></div>
    <div class="cell" data-index="2"></div>
    <div class="cell" data-index="3"></div>
    <div class="cell" data-index="4"></div>
    <div class="cell" data-index="5"></div>
    <div class="cell" data-index="6"></div>
    <div class="cell" data-index="7"></div>
    <div class="cell" data-index="8"></div>
  </div>

  <button id="resetBtn" class="btn">🔄 Restart Game</button>
</main>

<script src="js/game-score.js"></script>
<script>
(() => {
  const board = document.querySelectorAll('.cell');
  const resetBtn = document.getElementById('resetBtn');

  let currentPlayer = 'X';
  let gameActive = true;
  let gameState = ["","","","","","","","",""];

  let scoreX = 0, scoreO = 0, draws = 0;

  const scoreXEl = document.getElementById('scoreX');
  const scoreOEl = document.getElementById('scoreO');
  const drawsEl = document.getElementById('draws');

  const winningConditions = [
    [0,1,2], [3,4,5], [6,7,8],
    [0,3,6], [1,4,7], [2,5,8],
    [0,4,8], [2,4,6]
  ];

 function handleCellClick(e) {
  const idx = e.target.dataset.index;
  if (gameState[idx] !== "" || !gameActive) return;

  gameState[idx] = currentPlayer;

  e.target.textContent = currentPlayer;
  e.target.classList.add(currentPlayer === 'X' ? 'x' : 'o'); // <-- Add this

  checkResult();
}


  function checkResult() {
    let won = false;

    for (let cond of winningConditions) {
      const [a,b,c] = cond;
      if (gameState[a] && gameState[a] === gameState[b] && gameState[a] === gameState[c]) {
        won = true;
        document.querySelectorAll('.cell')[a].classList.add('win');
        document.querySelectorAll('.cell')[b].classList.add('win');
        document.querySelectorAll('.cell')[c].classList.add('win');
        break;
      }
    }

    if (won) {
      gameActive = false;
      currentPlayer === "X" ? scoreX++ : scoreO++;
      updateScore();
      saveGameRecord({ game: "tic_tac_toe.jsp", score: currentPlayer === "X" ? scoreX : scoreO });
      return;
    }

    if (!gameState.includes("")) {
      gameActive = false;
      draws++;
      updateScore();
      return;
    }

    currentPlayer = currentPlayer === "X" ? "O" : "X";
  }

  function updateScore(){
    scoreXEl.textContent = scoreX;
    scoreOEl.textContent = scoreO;
    drawsEl.textContent = draws;
  }

  resetBtn.addEventListener('click', () => {
    gameState = ["","","","","","","","",""];
    currentPlayer = "X";
    gameActive = true;
    board.forEach(c => {
      c.textContent = "";
      c.classList.remove('win', 'x', 'o');
    });
  });

  board.forEach(c => c.addEventListener('click', handleCellClick));
})();
</script>

</body>
</html>
