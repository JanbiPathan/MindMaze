<%-- 
    Document   : muzerunner
    Created on : 28 Nov 2025, 6:48:07 pm
    Author     : janbi
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Muze Runner | MindMaze</title>
  <link rel="stylesheet" href="css/muzerunner.css">
  <meta name="viewport" content="width=device-width,initial-scale=1">
</head>
<body>

<header class="header">
  <h1 class="logo">🎮 MindMaze Games Hub</h1>
  <nav class="nav-links">
    <a href="game">Back to Games</a>
  </nav>
</header>

<main class="runner-wrap">
  <section class="runner-panel">
    <h2 class="runner-title">🏃‍♂️ Muze Runner</h2>

    <div class="game-area">
      <canvas id="gameCanvas" width="900" height="360"></canvas>
      <div class="hud">
        <div>Score: <span id="score">0</span></div>
        <div>High: <span id="best">0</span></div>
      </div>
      <div class="controls">
        <button id="restartBtn" class="btn">Restart</button>
        <div class="hint">Press <b>Space / ↑</b> or Tap to Jump</div>
      </div>
    </div>

    <p class="desc">Jump over obstacles, collect orbs to get points. Speed increases slowly.</p>
  </section>
</main>

<script src="js/game-score.js"></script>
<script>
(() => {
  const canvas = document.getElementById('gameCanvas');
  const ctx = canvas.getContext('2d');

  // HUD
  const scoreEl = document.getElementById('score');
  const bestEl = document.getElementById('best');
  const restartBtn = document.getElementById('restartBtn');

  // Game constants
  const W = canvas.width;
  const H = canvas.height;
  const GROUND_Y = H - 70;
  const GRAVITY = 0.9;

  // Player
  const player = {
    x: 80,
    y: GROUND_Y - 48,
    w: 48,
    h: 48,
    vy: 0,
    onGround: true,
    color: '#00c8ff'
  };

  let obstacles = [];
  let orbs = [];
  let spawnTimer = 0;
  let orbTimer = 0;
  let speed = 3.0;
  let score = 0;
  let best = localStorage.getItem('muzerunner_best') || 0;
  let running = true;
  let tick = 0;
  bestEl.textContent = best;

  // Input
  let canJump = true;
  function jump() {
    if (!canJump) return;
    if (player.onGround) {
      player.vy = -18;
      player.onGround = false;
      canJump = false;
      // small timeout to avoid double jumps from single key press
      setTimeout(()=> canJump = true, 320);
    }
  }

  window.addEventListener('keydown', (e) => {
    if (e.code === 'Space' || e.code === 'ArrowUp') {
      e.preventDefault();
      jump();
      if (!running) start();
    }
    if (e.code === 'KeyR') restart();
  });

  // Touch / click
  canvas.addEventListener('touchstart', (e) => {
    e.preventDefault();
    jump();
    if (!running) start();
  }, {passive:false});
  canvas.addEventListener('mousedown', (e) => {
    jump();
    if (!running) start();
  });

  // restart button
  restartBtn.addEventListener('click', () => {
    restart();
  });

  // helpers
  function rectsOverlap(a,b) {
    return !(a.x + a.w < b.x || a.x > b.x + b.w || a.y + a.h < b.y || a.y > b.y + b.h);
  }

  // create obstacle
  function createObstacle() {
    const h = 40 + Math.random()*60; // variable height
    const w = 28 + Math.random()*38;
    const y = GROUND_Y - h;
    const x = W + 60;
    obstacles.push({x, y, w, h, color:'#0d4b6b'});
  }

  // create orb (collectible)
  function createOrb() {
    const size = 16;
    const x = W + 40;
    const y = GROUND_Y - 120 - Math.random()*80;
    orbs.push({x,y,w:size,h:size, color:'#ffd700'});
  }

  // update world
  function update(dt) {
    if (!running) return;
    tick++;
    // player physics
    player.vy += GRAVITY * (dt/16);
    player.y += player.vy * (dt/16);
    if (player.y + player.h >= GROUND_Y) {
      player.y = GROUND_Y - player.h;
      player.vy = 0;
      player.onGround = true;
    }

    // spawn obstacles
    spawnTimer += dt;
    if (spawnTimer > 2000 - Math.min(1100, speed * 140)) {
      createObstacle();
      spawnTimer = 0;
    }

    // spawn orbs
    orbTimer += dt;
    if (orbTimer > 3000) {
      if (Math.random() > 0.4) createOrb();
      orbTimer = 0;
    }

    // move obstacles
    obstacles.forEach(o => { o.x -= speed * (dt/16); });
    obstacles = obstacles.filter(o => o.x + o.w > -50);

    // move orbs
    orbs.forEach(o => { o.x -= (speed-0.5) * (dt/16); });
    orbs = orbs.filter(o => o.x + o.w > -50);

    // collisions with obstacles
    obstacles.forEach(o => {
      const a = {x:player.x, y:player.y, w:player.w, h:player.h};
      const b = {x:o.x, y:o.y, w:o.w, h:o.h};
      if (rectsOverlap(a,b)) {
        // hit -> stop
        running = false;
        if (score > best) {
          best = score;
          localStorage.setItem('muzerunner_best', best);
          bestEl.textContent = best;
        }
        saveGameRecord({ game: 'mazerunner.jsp', score: Math.floor(score) });
      }
    });

    // collect orbs
    orbs = orbs.filter(ob => {
      if (rectsOverlap(player, ob)) {
        score += 10;
        return false;
      }
      return true;
    });

    // increase difficulty over time
    if (tick % 240 === 0) speed += 0.12;

    // incremental score
    score += 0.02 * (dt/16) * Math.max(1, speed/2);
    score = Math.floor(score);
    scoreEl.textContent = score;
  }

  // draw
  function draw() {
    // clear
    ctx.clearRect(0,0,W,H);

    // background gradient (homepage-like blue)
    const g = ctx.createLinearGradient(0,0,0,H);
    g.addColorStop(0, '#06345a');
    g.addColorStop(1, '#003a6b');
    ctx.fillStyle = g;
    ctx.fillRect(0,0,W,H);

    // distant hills / stripes for parallax
    ctx.fillStyle = 'rgba(0,0,0,0.06)';
    for (let i=0;i<5;i++) {
      const hh = 20 + i*14;
      ctx.fillRect(0, GROUND_Y - hh - 20 + (i%2)*6, W, hh);
    }

    // ground
    ctx.fillStyle = '#042d46';
    ctx.fillRect(0, GROUND_Y, W, H - GROUND_Y);

    // orbs
    orbs.forEach(o => {
      ctx.beginPath();
      ctx.arc(o.x + o.w / 2, o.y + o.h / 2, o.w / 2, 0, Math.PI * 2);
      ctx.fillStyle = o.color;
      ctx.fill();

      // shine
      ctx.fillStyle = 'rgba(255,255,255,0.6)';
      ctx.fillRect(o.x + 3, o.y + 3, 4, 4);
    });

    // obstacles
    obstacles.forEach(o => {
      ctx.fillStyle = '#063a55';
      roundRect(ctx, o.x, o.y, o.w, o.h, 6);
      ctx.fillStyle = 'rgba(255,255,255,0.03)';
      ctx.fillRect(o.x+6, o.y+6, o.w-12, o.h-12);
    });

    // player (rounded square with a small 'cap' design)
    roundRect(ctx, player.x, player.y, player.w, player.h, 10, true, player.color);
    // player eye / detail
    ctx.fillStyle = '#002233';
    ctx.fillRect(player.x + player.w - 18, player.y + 14, 10, 10);
    ctx.fillStyle = '#00e0ff';
    ctx.fillRect(player.x + 6, player.y + 8, 8, 8);

    // if game over overlay
    if (!running) {
      ctx.fillStyle = 'rgba(0,0,0,0.45)';
      ctx.fillRect(0,0,W,H);
      ctx.fillStyle = '#fff';
      ctx.font = '28px Poppins, sans-serif';
      ctx.textAlign = 'center';
      ctx.fillText('Game Over', W/2, H/2 - 10);
      ctx.font = '16px Poppins, sans-serif';
      ctx.fillText('Press Restart to try again', W/2, H/2 + 24);
    }
  }

  // helper to draw rounded rect
  function roundRect(ctx, x, y, w, h, r, fill=false, color='#fff') {
    ctx.beginPath();
    ctx.moveTo(x+r, y);
    ctx.arcTo(x+w, y, x+w, y+h, r);
    ctx.arcTo(x+w, y+h, x, y+h, r);
    ctx.arcTo(x, y+h, x, y, r);
    ctx.arcTo(x, y, x+w, y, r);
    ctx.closePath();
    if (fill) {
      ctx.fillStyle = color;
      ctx.fill();
    } else {
      ctx.strokeStyle = '#ffc600';
      ctx.lineWidth = 4;
      ctx.stroke();
    }
  }

  // main loop
  let last = performance.now();
  function loop(now) {
    const dt = Math.min(60, now - last);
    last = now;
    update(dt);
    draw();
    requestAnimationFrame(loop);
  }

  // reset & start
  function restart() {
    obstacles = [];
    orbs = [];
    spawnTimer = orbTimer = 0;
    speed = 3.0;
    score = 0;
    tick = 0;
    running = true;
    player.y = GROUND_Y - player.h;
    player.vy = 0;
    player.onGround = true;
    scoreEl.textContent = 0;
  }

  function start() {
    if (!running) restart();
    running = true;
  }

  // initial shuffle to avoid immediate solved path
  (function initShuffle(){
    for (let i=0;i<2;i++) createObstacle();
  })();

  // start loop
  requestAnimationFrame(loop);

  // expose restart
  window.muzeRunnerRestart = restart;

})();
</script>

</body>
</html>
