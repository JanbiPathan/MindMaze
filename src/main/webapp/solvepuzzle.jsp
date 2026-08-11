<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Colorful Sliding Puzzle</title>
    <link rel="stylesheet" type="text/css" href="css/solvepuzzle.css">
</head>
<body>

<div class="container">
    <h1>Sliding Puzzle Game</h1>
    <p class="instruction">Arrange tiles in correct order by sliding them.</p>

    <div id="puzzle" class="puzzle-grid"></div>

    <button id="shuffleBtn" class="btn">Shuffle</button>
    <p id="moves" class="moves">Moves: 0</p>
</div>

<script>
// Initial puzzle tiles
let tiles = [1,2,3,4,5,6,7,8,0];
let moveCount = 0;

function renderPuzzle() {
    const puzzle = document.getElementById("puzzle");
    puzzle.innerHTML = "";

    tiles.forEach((num, index) => {
        const tile = document.createElement("div");

        if (num === 0) {
            tile.className = "tile empty";
        } else {
            tile.className = "tile color" + num;
            tile.textContent = num;
            tile.addEventListener("click", () => moveTile(index));
        }

        puzzle.appendChild(tile);
    });
}

function moveTile(index) {
    const emptyIndex = tiles.indexOf(0);
    const validMoves = [index - 1, index + 1, index - 3, index + 3];

    if (validMoves.includes(emptyIndex)) {
        [tiles[index], tiles[emptyIndex]] = [tiles[emptyIndex], tiles[index]];
        moveCount++;
        document.getElementById("moves").textContent = "Moves: " + moveCount;
        renderPuzzle();
        checkWin();
    }
}

function shuffle() {
    for (let i = tiles.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        [tiles[i], tiles[j]] = [tiles[j], tiles[i]];
    }
    moveCount = 0;
    document.getElementById("moves").textContent = "Moves: 0";
    renderPuzzle();
}

function checkWin() {
    const winState = [1,2,3,4,5,6,7,8,0];
    if (JSON.stringify(tiles) === JSON.stringify(winState)) {
        alert("🎉 Congratulations! Puzzle solved.");
    }
}

document.getElementById("shuffleBtn").addEventListener("click", shuffle);

renderPuzzle();
</script>

</body>
</html>
