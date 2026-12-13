<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Word Search | MindMaze</title>
    <link rel="stylesheet" href="css/makewords.css">
    <script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.5.1/dist/confetti.browser.min.js"></script>
</head>
<body>

<div class="wordsearch-container">
  <h2>🔎 Find the Hidden Words</h2>

  <div id="grid" class="grid"></div>

  <div class="word-list">
    <h3>Words to Find</h3>
    <ul id="wordsList">
      <li>CAT</li>
      <li>VAN</li>
      <li>WAN</li>
      <li>FAN</li>
      <li>TAP</li>
      <li>STAR</li>
    </ul>
  </div>

  <div class="score">Score: <span id="score">0</span></div>
  <button id="resetBtn" class="reset-btn">Restart</button>
  <a href="game" class="reset-btn" style="display:inline-block; text-decoration:none; margin-left:8px;">Back to Games</a>
</div>

<script src="js/game-score.js"></script>
<script>
const gridLetters = [
  ["I","S","J","T","A","P","L"],
  ["C","A","T","V","A","N","A"],
  ["S","T","A","R","F","A","N"],
  ["T","W","A","N","I","S","T"]
];

const words = ["CAT","VAN","WAN","FAN","TAP","STAR"];
let selectedCells = [];
let foundWordsSet = new Set();
let score = 0;

const grid = document.getElementById("grid");
const scoreEl = document.getElementById("score");

function renderGrid(){
  grid.innerHTML = "";
  gridLetters.forEach((row, r)=>{
    row.forEach((letter, c)=>{
      const cell = document.createElement("div");
      cell.className = "cell";
      cell.textContent = letter;
      cell.dataset.r = r;
      cell.dataset.c = c;
      cell.onclick = () => selectLetter(r, c, letter, cell);
      grid.appendChild(cell);
    });
  });
}

function clearSelection(){
  selectedCells.forEach(item => item.el.classList.remove("selected"));
  selectedCells = [];
}

function isAdjacent(a, b){
  const dr = Math.abs(a.r - b.r);
  const dc = Math.abs(a.c - b.c);
  return dr <= 1 && dc <= 1 && (dr + dc > 0);
}

function selectLetter(r, c, letter, el){
  if (selectedCells.some(item => item.el === el)) {
    clearSelection();
    return;
  }

  if (selectedCells.length > 0 && !isAdjacent(selectedCells[selectedCells.length - 1], { r, c })) {
    clearSelection();
  }

  selectedCells.push({ r, c, letter, el });
  el.classList.add("selected");

  const word = selectedCells.map(item => item.letter).join("");
  if (words.includes(word) && !foundWordsSet.has(word)) {
    foundWordsSet.add(word);
    score += word.length * 10;
    scoreEl.textContent = score;

    selectedCells.forEach(item => item.el.classList.add("found"));
    markFound(word);
    clearSelection();
    checkCompletion();
  } else if (!words.some(w => !foundWordsSet.has(w) && w.startsWith(word))) {
    // Allow starting over immediately if current sequence cannot match any remaining word
    setTimeout(clearSelection, 220);
  }
}

function markFound(word){
  document.querySelectorAll("#wordsList li").forEach(li=>{
    if (li.textContent === word) li.classList.add("completed");
  });
}

function checkCompletion(){
  if (foundWordsSet.size === words.length) {
    saveGameRecord({
      game: "makeWords.jsp",
      correctMatches: foundWordsSet.size,
      score: score
    });
    launchConfetti();
    setTimeout(() => {
      alert("🎉 Congratulations! You found all the words! Score: " + score);
    }, 500);
  }
}

document.getElementById("resetBtn").onclick = () =>{
  clearSelection();
  foundWordsSet.clear();
  score = 0;
  scoreEl.textContent = 0;

  document.querySelectorAll(".cell")
    .forEach(c => c.classList.remove("selected", "found"));

  document.querySelectorAll("#wordsList li")
    .forEach(li => li.classList.remove("completed"));
};

function launchConfetti() {
  if (typeof confetti !== "function") return;
  const duration = 2000;
  const end = Date.now() + duration;

  (function frame() {
    confetti({ particleCount: 10, spread: 70 });
    if (Date.now() < end) requestAnimationFrame(frame);
  })();
}

renderGrid();
</script>

</body>
</html>
