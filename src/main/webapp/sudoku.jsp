<%-- 
    Document   : sudoku
    Created on : 26 Nov 2025, 9:40:10 am
    Author     : janbi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>MindMaze | Sudoku</title>
  <link rel="stylesheet" href="css/game.css"> <!-- keep homepage/game theme -->
  <link rel="stylesheet" href="css/sudoku.css"> <!-- sudoku-specific -->
  <meta name="viewport" content="width=device-width,initial-scale=1">
</head>
<body>

<header class="header">
  <h1 class="logo">🎮 MindMaze Games Hub</h1>
  <nav class="nav-links">
    <a href="game">Back to Games</a>
  </nav>
</header>

<main class="sudoku-wrap">
  <section class="sudoku-panel">
    <div class="sudoku-header">
      <div class="sudoku-title">
        <h2>Sudoku</h2>
        <p class="muted">Logic & Math · Sharpen your brain</p>
      </div>

      <div class="sudoku-controls">
        <label>Difficulty:
          <select id="difficulty">
            <option value="easy">Easy</option>
            <option value="medium" selected>Medium</option>
            <option value="hard">Hard</option>
          </select>
        </label>

        <button id="newBtn" class="btn">New</button>
        <button id="hintBtn" class="btn">Hint</button>
        <button id="validateBtn" class="btn">Validate</button>
        <button id="solveBtn" class="btn">Show Solution</button>
        <button id="saveBtn" class="btn">Save</button>
        <button id="loadBtn" class="btn">Load</button>
      </div>
    </div>

    <div class="status-row">
      <div>Time: <span id="timer">00:00</span></div>
      <div>Moves: <span id="moves">0</span></div>
      <div>Score: <span id="score">0</span></div>
    </div>

    <div id="board" class="sudoku-board"></div>

    <div class="num-pad">
      <!-- number pad for mobile input -->
      <button class="num">1</button>
      <button class="num">2</button>
      <button class="num">3</button>
      <button class="num">4</button>
      <button class="num">5</button>
      <button class="num">6</button>
      <button class="num">7</button>
      <button class="num">8</button>
      <button class="num">9</button>
      <button id="erase" class="num">⌫</button>
    </div>
  </section>
</main>

<!-- game logic -->
<script src="js/game-score.js"></script>
<script>
(() => {
  const qs = s => document.querySelector(s);
  const qsa = s => Array.from(document.querySelectorAll(s));

  const boardEl = qs('#board');
  const timerEl = qs('#timer');
  const movesEl = qs('#moves');
  const scoreEl = qs('#score');
  const difficultySelect = qs('#difficulty');
  const newBtn = qs('#newBtn');
  const hintBtn = qs('#hintBtn');
  const validateBtn = qs('#validateBtn');
  const solveBtn = qs('#solveBtn');
  const saveBtn = qs('#saveBtn');
  const loadBtn = qs('#loadBtn');
  const numPad = qs('.num-pad');

  let solution = [];
  let puzzle = [];
  let userGrid = [];
  let selectedCell = null;
  let timer = 0, timerInterval = null;
  let moves = 0;

  const PUZZLES = {
    easy: [
      { p: '530070000600195000098000060800060003400803001700020006060000280000419005000080079',
        s: '534678912672195348198342567859761423426853791713924856961537284287419635345286179' }
    ],
    medium: [
      { p: '000260701680070090190004500820100040004602900050003028009300074040050036703018000',
        s: '435269781682571493197834562826195347374682915951743628519326874248957136763418259' }
    ],
    hard: [
      { p: '000000907000420180000705026100904000050000040000507009920108000034059000507000000',
        s: '462831957795426183381795426173984265659312748248567319926178534834259671517643892' }
    ]
  };

  const toRC = (i) => [Math.floor(i/9), i%9];
  const toI = (r,c) => r*9+c;

  function generate(difficulty='medium'){
    const list = PUZZLES[difficulty] || PUZZLES.medium;
    const chosen = list[Math.floor(Math.random()*list.length)];
    puzzle = []; solution = []; userGrid = [];

    for (let i=0;i<81;i++){
      const pv = parseInt(chosen.p[i]);
      const sv = parseInt(chosen.s[i]);
      puzzle.push(pv);
      solution.push(sv);
      userGrid.push(pv);
    }

    moves = 0;
    updateMoves();
    resetTimer();
    render();
  }

  function render(){
    boardEl.innerHTML = '';
    for (let r=0;r<9;r++){
      for (let c=0;c<9;c++){
        const i = toI(r,c);
        const val = userGrid[i];
        const cell = document.createElement('div');
        cell.className = 'cell';
        cell.dataset.index = i;

        if (puzzle[i]!==0){
          cell.classList.add('given');
          cell.textContent = val;
        } else {
          cell.classList.add('empty');
          cell.textContent = val===0 ? '' : val;
          cell.tabIndex = 0;
        }

        if (selectedCell===i){
          cell.classList.add('selected');
        }

        cell.addEventListener('click', ()=> onCellClick(i));
        boardEl.appendChild(cell);
      }
    }

    scoreEl.textContent = computeScore();
    highlightSelected();
  }

  function onCellClick(i){
    if (puzzle[i] !== 0) return;

    qsa('.cell.selected').forEach(c => c.classList.remove('selected'));
    selectedCell = i;

    highlightSelected();
  }

  function highlightSelected(){
    if (selectedCell == null) return;
    const cell = boardEl.querySelector(`[data-index="${selectedCell}"]`);
    if (cell) cell.classList.add('selected');
  }

  function setCell(i, v){
    if (puzzle[i] !== 0) return;

    selectedCell = i;
    userGrid[i] = v;
    moves++;
    updateMoves();
    render();
    checkComplete();
  }

  function giveHint(){
    const empties = userGrid.map((v,i)=> v===0?i:-1).filter(i=>i>=0);
    if (!empties.length) return alert('No empty cells!');
    const idx = empties[Math.floor(Math.random()*empties.length)];
    userGrid[idx] = solution[idx];
    moves++; updateMoves();
    render();
    checkComplete();
  }

  function validate(){
    const errors = [];
    for (let i=0;i<81;i++){
      if (userGrid[i]!==0 && userGrid[i]!==solution[i]) errors.push(i);
    }

    qsa('.cell').forEach(c=>c.classList.remove('wrong'));
    if (errors.length){
      errors.forEach(i=>{
        const el = boardEl.querySelector(`[data-index="${i}"]`);
        if (el) el.classList.add('wrong');
      });
      setTimeout(()=>qsa('.wrong').forEach(c=>c.classList.remove('wrong')),1200);
      alert('Incorrect entries highlighted.');
    } else alert('Looks good!');
  }

  function showSolution(){
    if (!confirm('Are you sure?')) return;
    for (let i=0;i<81;i++) userGrid[i] = solution[i];
    render();
    stopTimer();
    alert('Solution filled!');
  }

  function checkComplete(){
    if (userGrid.every((v,i)=>v===solution[i])){
      stopTimer();
      const finalScore = computeScore();
      const lvl = difficultySelect.value === 'hard' ? 3 : (difficultySelect.value === 'medium' ? 2 : 1);
      saveGameRecord({ game: 'sudoku.jsp', level: lvl, score: finalScore });
      alert('🎉 Completed! Score: ' + finalScore);
    }
  }

  function saveGame(){
    const payload = {
      difficulty: difficultySelect.value,
      puzzle,
      solution,
      userGrid,
      timer,
      moves
    };
    localStorage.setItem('mindmaze_sudoku_save', JSON.stringify(payload));
    alert('Game saved!');
  }

  function loadGame(){
    const raw = localStorage.getItem('mindmaze_sudoku_save');
    if (!raw) return alert('No saved game found.');
    try {
      const saved = JSON.parse(raw);
      difficultySelect.value = saved.difficulty || 'medium';
      puzzle = saved.puzzle;
      solution = saved.solution;
      userGrid = saved.userGrid;
      timer = saved.timer || 0;
      moves = saved.moves || 0;
      selectedCell = null;
      updateMoves();
      timerEl.textContent = formatTime(timer);
      startTimer();
      render();
    } catch (e) {
      alert('Saved game could not be loaded.');
    }
  }

  function startTimer(){
    stopTimer();
    timerInterval = setInterval(()=>{
      timer++;
      timerEl.textContent = formatTime(timer);
      scoreEl.textContent = computeScore();
    },1000);
  }

  function stopTimer(){ if (timerInterval) clearInterval(timerInterval); timerInterval=null; }
  function resetTimer(){ stopTimer(); timer=0; timerEl.textContent=formatTime(timer); startTimer(); }

  function updateMoves(){ movesEl.textContent = moves; }

  function computeScore(){
    const base = difficultySelect.value==='hard'?300:(difficultySelect.value==='medium'?200:120);
    return Math.max(0, base - Math.floor(timer/5) - Math.floor(moves/2));
  }

  function formatTime(s){
    const mm = String(Math.floor(s/60)).padStart(2,'0');
    const ss = String(s%60).padStart(2,'0');
    return mm+':'+ss;
  }

  numPad.addEventListener('click',(e)=>{
    if (!e.target.classList.contains('num')) return;
    if (e.target.id==='erase'){ if (selectedCell!=null) setCell(selectedCell,0); return; }
    if (selectedCell==null) return;
    setCell(selectedCell, parseInt(e.target.textContent));
  });

  document.addEventListener('keydown', (e) => {
    if (selectedCell == null) return;
    if (e.key >= '1' && e.key <= '9') {
      setCell(selectedCell, parseInt(e.key, 10));
    } else if (e.key === 'Backspace' || e.key === 'Delete' || e.key === '0') {
      setCell(selectedCell, 0);
    }
  });

  newBtn.addEventListener('click', ()=>generate(difficultySelect.value));
  hintBtn.addEventListener('click', giveHint);
  validateBtn.addEventListener('click', validate);
  solveBtn.addEventListener('click', showSolution);
  saveBtn.addEventListener('click', saveGame);
  loadBtn.addEventListener('click', loadGame);

  generate(difficultySelect.value);
})();
</script>


</body>
</html>

