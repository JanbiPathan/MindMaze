/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
const fruits = ["🍎","🍇","🍉","🍍","🍒","🍓","🍋","🥝","🍌","🍑","🥥","🍈"];
let gameBoard = document.getElementById("game-board");
let scoreDisplay = document.getElementById("score");
let flipsDisplay = document.getElementById("flips");
let levelDisplay = document.getElementById("level");
let modal = document.getElementById("levelCompleteModal");
let levelSummary = document.getElementById("levelSummary");

let level = 1;
let score = 0;
let flips = 0;
let flippedCard = false;
let firstCard, secondCard;
let lockBoard = false;
let matchedPairs = 0;

function shuffle(array) {
  return array.sort(() => 0.5 - Math.random());
}

function generateCards(level) {
  let pairsCount = Math.min(fruits.length, 4 + (level - 1) * 2); // Level 1=4, Level2=6, Level3=8...
  let selected = shuffle([...fruits]).slice(0, pairsCount);
  let cardsArray = shuffle([...selected, ...selected]);

  gameBoard.innerHTML = "";
  gameBoard.style.gridTemplateColumns = `repeat(${Math.ceil(Math.sqrt(pairsCount * 2))}, 90px)`;

  cardsArray.forEach(symbol => {
    const card = document.createElement("div");
    card.classList.add("card");
    card.innerHTML = `
      <div class="front">${symbol}</div>
      <div class="back"></div>
    `;
    card.addEventListener("click", flipCard);
    gameBoard.appendChild(card);
  });

  score = 0;
  flips = 0;
  matchedPairs = 0;
  scoreDisplay.textContent = score;
  flipsDisplay.textContent = flips;
  levelDisplay.textContent = level;
}

function flipCard() {
  if (lockBoard) return;
  if (this === firstCard) return;

  this.classList.add("flip");
  flips++;
  flipsDisplay.textContent = flips;

  if (!flippedCard) {
    flippedCard = true;
    firstCard = this;
    return;
  }

  secondCard = this;
  checkMatch();
}

function checkMatch() {
  const isMatch = firstCard.querySelector(".front").textContent ===
                  secondCard.querySelector(".front").textContent;

  if (isMatch) {
    score++;
    matchedPairs++;
    scoreDisplay.textContent = score;
    disableCards();
    if (matchedPairs === gameBoard.children.length / 2) {
      setTimeout(showLevelComplete, 500);
    }
  } else {
    unflipCards();
  }
}

function disableCards() {
  firstCard.removeEventListener("click", flipCard);
  secondCard.removeEventListener("click", flipCard);
  resetBoard();
}

function unflipCards() {
  lockBoard = true;
  setTimeout(() => {
    firstCard.classList.remove("flip");
    secondCard.classList.remove("flip");
    resetBoard();
  }, 800);
}

function resetBoard() {
  [flippedCard, lockBoard] = [false, false];
  [firstCard, secondCard] = [null, null];
}

function showLevelComplete() {
  if (typeof saveGameRecord === "function") {
    saveGameRecord({
      game: "memory3.html",
      level: level,
      correctMatches: score,
      flips: flips,
      score: Math.max(10, score * 20 - flips)
    });
  }
  modal.style.display = "flex";
  levelSummary.innerHTML = `
    Level ${level} Complete!<br>
    ✅ Matches: ${score}<br>
    🔁 Flips: ${flips}
  `;
}

// Buttons
document.getElementById("restart").onclick = () => generateCards(level);
document.getElementById("nextLevel").onclick = () => nextLevel();
document.getElementById("prevLevel").onclick = () => prevLevel();

document.getElementById("nextBtn").onclick = () => {
  modal.style.display = "none";
  nextLevel();
};
document.getElementById("prevBtn").onclick = () => {
  modal.style.display = "none";
  prevLevel();
};
document.getElementById("closeBtn").onclick = () => {
  window.location.href = "index.jsp";
};

function nextLevel() {
  level++;
  modal.style.display = "none";
  generateCards(level);
}

function prevLevel() {
  if (level > 1) level--;
  modal.style.display = "none";
  generateCards(level);
}

window.onload = () => generateCards(level);
