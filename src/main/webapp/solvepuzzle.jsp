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
    <a href="game" class="btn" style="display:inline-block; text-decoration:none; margin-left:8px;">Back to Games</a>
    <p id="moves" class="moves">Moves: 0</p>
</div>

<script src="js/game-score.js"></script>
<script>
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
    const r1 = Math.floor(index / 3), c1 = index % 3;
    const r2 = Math.floor(emptyIndex / 3), c2 = emptyIndex % 3;

    if (Math.abs(r1 - r2) + Math.abs(c1 - c2) === 1) {
        [tiles[index], tiles[emptyIndex]] = [tiles[emptyIndex], tiles[index]];
        moveCount++;
        document.getElementById("moves").textContent = "Moves: " + moveCount;
        renderPuzzle();
        checkWin();
    }
}

function isSolvable(arr) {
    let inversions = 0;
    const nums = arr.filter(n => n !== 0);
    for (let i = 0; i < nums.length; i++) {
        for (let j = i + 1; j < nums.length; j++) {
            if (nums[i] > nums[j]) inversions++;
        }
    }
    return inversions % 2 === 0;
}

function isSolved(arr) {
    return arr.every((val, idx) => val === (idx < 8 ? idx + 1 : 0));
}

function shuffle() {
    do {
        for (let i = tiles.length - 1; i > 0; i--) {
            const j = Math.floor(Math.random() * (i + 1));
            [tiles[i], tiles[j]] = [tiles[j], tiles[i]];
        }
    } while (!isSolvable(tiles) || isSolved(tiles));

    moveCount = 0;
    document.getElementById("moves").textContent = "Moves: 0";
    renderPuzzle();
}

function checkWin() {
    if (isSolved(tiles) && moveCount > 0) {
        const score = Math.max(10, 200 - moveCount * 2);
        saveGameRecord({ game: "solvepuzzle.jsp", flips: moveCount, score });
        alert("🎉 Congratulations! Puzzle solved in " + moveCount + " moves.");
    }
}

document.getElementById("shuffleBtn").addEventListener("click", shuffle);

shuffle();
</script>

</body>
</html>
