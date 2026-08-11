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
</div>

<script>
const gridLetters = [
  ["I","S","J","T","A","P","L"],
  ["C","A","T","V","A","N","A"],
  ["J","P","R","Z","F","A","N"],
  ["T","W","A","N","I","S","T"]
];

const words = ["CAT","VAN","WAN","FAN","TAP","STAR"];
let selected = "";
let score = 0;

const grid = document.getElementById("grid");
const scoreEl = document.getElementById("score");

function renderGrid(){
  grid.innerHTML = "";
  gridLetters.forEach((row, r)=>{
    row.forEach((letter, c)=>{
      const cell = document.createElement("div");
      cell.className="cell";
      cell.textContent=letter;
      cell.dataset.pos = r+"-"+c;
      cell.onclick =()=> selectLetter(letter, cell);
      grid.appendChild(cell);
    });
  });
}

function selectLetter(l, el){
  selected += l;
  el.classList.add("selected");

  if(words.includes(selected)){
    score += selected.length * 10;
    scoreEl.textContent = score;

    document.querySelectorAll(".cell.selected")
      .forEach(cell=>cell.classList.add("found"));

    markFound(selected);
    selected = "";
  }
}

function markFound(word){
  document.querySelectorAll("#wordsList li").forEach(li=>{
    if(li.textContent===word) li.classList.add("completed");
  });

  document.querySelectorAll(".cell.selected")
    .forEach(cell=>cell.classList.remove("selected"));
}

document.getElementById("resetBtn").onclick = () =>{
  selected = "";
  score = 0;
  scoreEl.textContent = 0;

  document.querySelectorAll(".cell")
    .forEach(c => c.classList.remove("selected","found"));

  document.querySelectorAll("#wordsList li")
    .forEach(li => li.classList.remove("completed"));
};
let foundWords = 0;
const totalWords = 6;  // Update if you add more words

function updateScore() {
    foundWords++;
    document.getElementById("score").innerText = foundWords;

    if (foundWords === totalWords) {
        launchConfetti();
        setTimeout(() => {
            alert("🎉 Congratulations! You found all the words! 🎉");
        }, 500);
    }
}

function launchConfetti() {
    const duration = 2000;
    const end = Date.now() + duration;

    (function frame() {
        confetti({
            particleCount: 10,
            spread: 70
        });

        if (Date.now() < end) {
            requestAnimationFrame(frame);
        }
    })();
}


renderGrid();
</script>

</body>
</html>
