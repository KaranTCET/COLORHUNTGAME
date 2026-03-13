<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.colorhunt.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Color Hunt - Play</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: white;
            display: flex;
            flex-direction: column;
        }
        .navbar {
            display: flex; justify-content: space-between; align-items: center;
            padding: 14px 28px;
            background: rgba(255,255,255,0.05);
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }
        .navbar .logo {
            font-size: 1.4rem; font-weight: 800;
            background: linear-gradient(90deg, #ff6b6b, #ffe66d, #4ecdc4);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;
        }
        .nav-right { display: flex; align-items: center; gap: 12px; }
        .nav-right span { color: rgba(255,255,255,0.7); font-size: 0.88rem; }
        .btn {
            padding: 8px 16px; border-radius: 8px; font-size: 0.85rem;
            text-decoration: none; cursor: pointer; border: none;
            transition: all .25s; display: inline-block; font-weight: 500;
        }
        .btn-nav { background: rgba(255,255,255,0.1); border: 1px solid rgba(255,255,255,0.18); color: white; }
        .btn-nav:hover { background: rgba(255,255,255,0.18); }
        .btn-red { background: rgba(255,107,107,0.15); border: 1px solid rgba(255,107,107,0.35); color: #ff6b6b; }
        .btn-red:hover { background: rgba(255,107,107,0.28); }
        .btn-green  { background: linear-gradient(135deg,#4ecdc4,#44a08d); color: white; border: none; }
        .btn-green:hover { transform: translateY(-1px); box-shadow: 0 6px 18px rgba(78,205,196,0.35); }
        .btn-purple { background: linear-gradient(135deg,#6c5ce7,#a29bfe); color: white; border: none; }
        .btn-purple:hover { transform: translateY(-1px); }
        .btn-big { padding: 14px 36px; font-size: 1.05rem; border-radius: 12px; }

        .game-wrapper {
            flex: 1; display: flex; flex-direction: column;
            align-items: center; justify-content: center; padding: 20px 16px;
        }

        /* DIFFICULTY SCREEN */
        #difficultyScreen { text-align: center; max-width: 560px; width: 100%; }
        #difficultyScreen h2 {
            font-size: 2rem; margin-bottom: 8px;
            background: linear-gradient(90deg,#4ecdc4,#a29bfe);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;
        }
        #difficultyScreen p { color: rgba(255,255,255,0.5); margin-bottom: 28px; }
        .diff-cards { display: grid; grid-template-columns: repeat(3,1fr); gap: 14px; margin-bottom: 28px; }
        .diff-card {
            padding: 22px 14px; border-radius: 16px; cursor: pointer;
            border: 2px solid transparent; transition: all .25s; text-align: center;
            background: rgba(255,255,255,0.05);
        }
        .diff-card:hover, .diff-card.selected { transform: translateY(-4px); }
        .diff-card.easy   { border-color: rgba(78,205,196,0.3); }
        .diff-card.easy:hover,   .diff-card.easy.selected   { border-color: #4ecdc4; background: rgba(78,205,196,0.12); box-shadow: 0 0 24px rgba(78,205,196,0.25); }
        .diff-card.medium { border-color: rgba(255,230,109,0.3); }
        .diff-card.medium:hover, .diff-card.medium.selected { border-color: #ffe66d; background: rgba(255,230,109,0.1); box-shadow: 0 0 24px rgba(255,230,109,0.2); }
        .diff-card.hard   { border-color: rgba(255,107,107,0.3); }
        .diff-card.hard:hover,   .diff-card.hard.selected   { border-color: #ff6b6b; background: rgba(255,107,107,0.12); box-shadow: 0 0 24px rgba(255,107,107,0.25); }
        .diff-icon { font-size: 2.2rem; margin-bottom: 8px; }
        .diff-name { font-size: 1.05rem; font-weight: 700; margin-bottom: 6px; }
        .diff-card.easy   .diff-name { color: #4ecdc4; }
        .diff-card.medium .diff-name { color: #ffe66d; }
        .diff-card.hard   .diff-name { color: #ff6b6b; }
        .diff-desc { font-size: 0.75rem; color: rgba(255,255,255,0.45); line-height: 1.5; }
        .diff-badge { display: inline-block; margin-top: 8px; padding: 2px 10px; border-radius: 20px; font-size: 0.7rem; font-weight: 600; }
        .diff-card.easy   .diff-badge { background: rgba(78,205,196,0.2);  color: #4ecdc4; }
        .diff-card.medium .diff-badge { background: rgba(255,230,109,0.2); color: #ffe66d; }
        .diff-card.hard   .diff-badge { background: rgba(255,107,107,0.2); color: #ff6b6b; }

        /* GAME SCREEN */
        #gameScreen { display: none; width: 100%; max-width: 600px; }
        .stats-bar {
            display: flex; justify-content: space-between; align-items: center;
            background: rgba(255,255,255,0.06); border: 1px solid rgba(255,255,255,0.1);
            border-radius: 14px; padding: 10px 20px; margin-bottom: 14px;
        }
        .stat { text-align: center; }
        .stat-label { font-size: 0.65rem; color: rgba(255,255,255,0.38); text-transform: uppercase; letter-spacing: 1px; margin-bottom: 2px; }
        .stat-value { font-size: 1.25rem; font-weight: 700; }
        .timer-warn { color: #ff6b6b; animation: blink .5s ease infinite; }
        @keyframes blink { 0%,100%{opacity:1} 50%{opacity:.35} }
        .diff-pill { padding: 4px 14px; border-radius: 20px; font-size: 0.72rem; font-weight: 600; }
        .pill-easy   { background: rgba(78,205,196,0.2);  color: #4ecdc4; }
        .pill-medium { background: rgba(255,230,109,0.2); color: #ffe66d; }
        .pill-hard   { background: rgba(255,107,107,0.2); color: #ff6b6b; }

        .progress-wrap { margin-bottom: 14px; }
        .progress-label { display: flex; justify-content: space-between; font-size: 0.7rem; color: rgba(255,255,255,0.35); margin-bottom: 5px; }
        .progress-bar { height: 5px; background: rgba(255,255,255,0.08); border-radius: 3px; overflow: hidden; }
        .progress-fill { height: 100%; background: linear-gradient(90deg,#4ecdc4,#6c5ce7); border-radius: 3px; transition: width .4s ease; }

        .target-section { text-align: center; margin-bottom: 14px; }
        .target-label { font-size: 0.72rem; color: rgba(255,255,255,0.45); text-transform: uppercase; letter-spacing: 2px; margin-bottom: 6px; }
        .target-color-name { font-size: 1.4rem; font-weight: 700; margin-bottom: 8px; }
        .target-swatch {
            width: 64px; height: 64px; border-radius: 50%; margin: 0 auto;
            box-shadow: 0 0 30px rgba(255,255,255,0.2);
            border: 3px solid rgba(255,255,255,0.2); transition: background .3s;
        }

        /* THE FIX: grid wrapper centers tiles, tiles have explicit px size */
        .grid-wrapper {
            display: flex;
            justify-content: center;
            margin-bottom: 16px;
        }
        #colorGrid {
            display: grid;
            gap: 10px;
        }
        .color-tile {
            border-radius: 14px;
            border: 3px solid transparent;
            cursor: pointer;
            transition: all .18s ease;
            box-shadow: 0 4px 14px rgba(0,0,0,0.3);
            /* NO aspect-ratio, NO width:100% — size set by JS */
        }
        .color-tile:hover  { transform: scale(1.06); box-shadow: 0 8px 24px rgba(0,0,0,0.4); }
        .color-tile:active { transform: scale(.94); }
        .color-tile.correct { border-color: #4ecdc4; box-shadow: 0 0 28px rgba(78,205,196,0.7); transform: scale(1.06); }
        .color-tile.wrong   { border-color: #ff6b6b; box-shadow: 0 0 18px rgba(255,107,107,0.45); opacity: .35; }
        .color-tile.disabled { pointer-events: none; }

        .feedback {
            position: fixed; top: 50%; left: 50%;
            transform: translate(-50%,-50%) scale(0);
            font-size: 4rem; z-index: 200; pointer-events: none;
        }
        .feedback.show { animation: fbAnim .8s ease forwards; }
        @keyframes fbAnim {
            0%  { transform: translate(-50%,-50%) scale(0); opacity:1; }
            40% { transform: translate(-50%,-65%) scale(1.25); opacity:1; }
            100%{ transform: translate(-50%,-110%) scale(.8); opacity:0; }
        }

        #gameOverScreen { display: none; text-align: center; max-width: 460px; width: 100%; }
        .go-card {
            background: rgba(255,255,255,0.06); border: 1px solid rgba(255,255,255,0.12);
            border-radius: 22px; padding: 36px 30px;
        }
        .go-emoji { font-size: 4rem; margin-bottom: 10px; }
        .go-card h2 { font-size: 2rem; margin-bottom: 6px; }
        .final-score {
            font-size: 3.2rem; font-weight: 800; margin: 12px 0 4px;
            background: linear-gradient(90deg,#ffe66d,#ff6b6b);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;
        }
        .score-details { color: rgba(255,255,255,0.45); font-size: .88rem; margin-bottom: 8px; }
        .save-msg { font-size: .82rem; min-height: 22px; margin-bottom: 18px; }
        .save-msg.ok  { color: #4ecdc4; }
        .save-msg.err { color: #ff6b6b; }
        .go-btns { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }

        .score-popup {
            position: fixed; top: 80px; right: 24px;
            background: rgba(20,20,50,0.95); border: 1px solid rgba(255,255,255,0.12);
            border-radius: 10px; padding: 8px 16px; font-size: .88rem; font-weight: 700;
            transform: translateX(140%); transition: transform .3s ease; z-index: 150;
        }
        .score-popup.show  { transform: translateX(0); }
        .score-popup.plus  { color: #4ecdc4; }
        .score-popup.minus { color: #ff6b6b; }
    </style>
</head>
<body>

<nav class="navbar">
    <div class="logo">🎨 COLOR HUNT</div>
    <div class="nav-right">
        <span>👤 <%= user.getUsername() %></span>
        <a href="<%= request.getContextPath() %>/leaderboard" class="btn btn-nav">🏆 Leaderboard</a>
        <a href="<%= request.getContextPath() %>/logout" class="btn btn-red">Logout</a>
    </div>
</nav>

<div class="game-wrapper">

    <div id="difficultyScreen">
        <h2>🎨 Color Hunt</h2>
        <p>Choose your difficulty to begin</p>
        <div class="diff-cards">
            <div class="diff-card easy selected" onclick="selectDiff('Easy',this)">
                <div class="diff-icon">🟢</div>
                <div class="diff-name">Easy</div>
                <div class="diff-desc">4 color tiles · 2×2<br>50 questions · 60 sec<br>+10 pts correct / -3 wrong</div>
                <div class="diff-badge">Beginner</div>
            </div>
            <div class="diff-card medium" onclick="selectDiff('Medium',this)">
                <div class="diff-icon">🟡</div>
                <div class="diff-name">Medium</div>
                <div class="diff-desc">9 color tiles · 3×3<br>60 questions · 40 sec<br>+15 pts correct / -5 wrong</div>
                <div class="diff-badge">Intermediate</div>
            </div>
            <div class="diff-card hard" onclick="selectDiff('Hard',this)">
                <div class="diff-icon">🔴</div>
                <div class="diff-name">Hard</div>
                <div class="diff-desc">12 color tiles · 4×3<br>60 questions · 30 sec<br>+20 pts correct / -8 wrong</div>
                <div class="diff-badge">Expert</div>
            </div>
        </div>
        <button class="btn btn-green btn-big" onclick="startGame()">🚀 Start Game</button>
    </div>

    <div id="gameScreen">
        <div class="stats-bar">
            <div class="stat">
                <div class="stat-label">Score</div>
                <div class="stat-value" id="scoreDisplay">0</div>
            </div>
            <div class="stat">
                <div class="stat-label">Questions</div>
                <div class="stat-value" style="font-size:1rem;" id="qDoneDisplay">0 / 50</div>
            </div>
            <div class="stat">
                <div class="stat-label">Time</div>
                <div class="stat-value" id="timerDisplay">60</div>
            </div>
            <div class="stat">
                <div class="stat-label">✅ Right</div>
                <div class="stat-value" style="color:#4ecdc4;" id="correctDisplay">0</div>
            </div>
            <div class="stat">
                <div class="stat-label">❌ Wrong</div>
                <div class="stat-value" style="color:#ff6b6b;" id="wrongDisplay">0</div>
            </div>
            <div class="stat">
                <span class="diff-pill" id="diffPill">Easy</span>
            </div>
        </div>

        <div class="progress-wrap">
            <div class="progress-label">
                <span id="progressLabel">Level 1 — Question 1 / 5</span>
                <span id="streakLabel"></span>
            </div>
            <div class="progress-bar">
                <div class="progress-fill" id="progressFill" style="width:0%"></div>
            </div>
        </div>

        <div class="target-section">
            <div class="target-label">Find This Color</div>
            <div class="target-color-name" id="targetName">—</div>
            <div class="target-swatch" id="targetSwatch"></div>
        </div>

        <div class="grid-wrapper">
            <div id="colorGrid"></div>
        </div>
    </div>

    <div id="gameOverScreen">
        <div class="go-card">
            <div class="go-emoji" id="goEmoji">🎉</div>
            <h2>Game Over!</h2>
            <div class="final-score" id="finalScore">0</div>
            <div class="score-details" id="scoreDetails">—</div>
            <div class="save-msg" id="saveMsg"></div>
            <div class="go-btns">
                <button class="btn btn-green" onclick="backToDifficulty()">🔄 Play Again</button>
                <a href="<%= request.getContextPath() %>/leaderboard" class="btn btn-purple">🏆 Leaderboard</a>
            </div>
        </div>
    </div>

</div>

<div class="feedback" id="feedbackEl"></div>
<div class="score-popup" id="scorePopup"></div>

<script>
const CTX = '<%= request.getContextPath() %>';

const ALL_COLORS = [
    {name:"Red",        hex:"#e74c3c"},
    {name:"Blue",       hex:"#3498db"},
    {name:"Green",      hex:"#2ecc71"},
    {name:"Yellow",     hex:"#f1c40f"},
    {name:"Purple",     hex:"#9b59b6"},
    {name:"Orange",     hex:"#e67e22"},
    {name:"Pink",       hex:"#e91e8c"},
    {name:"Cyan",       hex:"#1abc9c"},
    {name:"Crimson",    hex:"#c0392b"},
    {name:"Royal Blue", hex:"#2471a3"},
    {name:"Lime",       hex:"#27ae60"},
    {name:"Amber",      hex:"#f39c12"},
    {name:"Violet",     hex:"#8e44ad"},
    {name:"Coral",      hex:"#e84393"},
    {name:"Teal",       hex:"#16a085"},
    {name:"Gold",       hex:"#d4ac0d"},
    {name:"Navy",       hex:"#1a5276"},
    {name:"Olive",      hex:"#7d6608"},
    {name:"Mint",       hex:"#00b894"},
    {name:"Peach",      hex:"#fd79a8"},
];

// cols = columns, size = tile px, totalQ = total questions in game
const DIFF_CONFIG = {
    Easy:   { tiles: 4,  cols: 2, size: 120, baseTime: 60, totalQ: 50, correct: 10, wrong: 3,  speed: 3 },
    Medium: { tiles: 9,  cols: 3, size: 100, baseTime: 40, totalQ: 60, correct: 15, wrong: 5,  speed: 5 },
    Hard:   { tiles: 12, cols: 4, size:  85, baseTime: 30, totalQ: 60, correct: 20, wrong: 8,  speed: 8 },
};

let difficulty = 'Easy', cfg = DIFF_CONFIG['Easy'];
let score = 0, timeLeft = 60, correct = 0, wrong = 0, totalTime = 0;
let questionsDone = 0, streak = 0;
let targetColor = null, timerInterval = null, questionStart = 0;

function selectDiff(d, el) {
    difficulty = d;
    document.querySelectorAll('.diff-card').forEach(c => c.classList.remove('selected'));
    el.classList.add('selected');
}

function startGame() {
    cfg = DIFF_CONFIG[difficulty];
    score = 0; timeLeft = cfg.baseTime;
    correct = 0; wrong = 0; totalTime = 0; questionsDone = 0; streak = 0;

    const pill = document.getElementById('diffPill');
    pill.textContent = difficulty;
    pill.className = 'diff-pill pill-' + difficulty.toLowerCase();

    switchScreen('gameScreen');
    updateStats();

    clearInterval(timerInterval);
    timerInterval = null;
    timerInterval = setInterval(tick, 1000);
    nextQuestion();
}

function nextQuestion() {
    const shuffled = [...ALL_COLORS].sort(() => Math.random() - 0.5);
    const selected = shuffled.slice(0, cfg.tiles);
    targetColor = selected[Math.floor(Math.random() * selected.length)];

    document.getElementById('targetName').textContent = targetColor.name;
    document.getElementById('targetSwatch').style.background = targetColor.hex;

    const grid = document.getElementById('colorGrid');

    // Set grid columns using pixel sizes — this is the key fix
    grid.style.display = 'grid';
    grid.style.gap = '10px';
    grid.style.gridTemplateColumns = 'repeat(' + cfg.cols + ', ' + cfg.size + 'px)';
    grid.innerHTML = '';

    selected.sort(() => Math.random() - 0.5).forEach(function(color) {
        const tile = document.createElement('div');
        tile.className = 'color-tile';
        // Explicit pixel dimensions on every tile — no CSS can override this
        tile.style.width  = cfg.size + 'px';
        tile.style.height = cfg.size + 'px';
        tile.style.background = color.hex;
        tile.dataset.name = color.name;
        tile.onclick = function() { handleClick(tile, color); };
        grid.appendChild(tile);
    });

    document.getElementById('progressLabel').textContent = 'Question ' + (questionsDone + 1) + ' / ' + cfg.totalQ;
    document.getElementById('progressFill').style.width  = ((questionsDone / cfg.totalQ) * 100) + '%';
    document.getElementById('streakLabel').textContent   = streak >= 3 ? '🔥 Streak x' + streak : '';

    questionStart = Date.now();
}

function handleClick(tile, color) {
    document.querySelectorAll('.color-tile').forEach(function(t) {
        t.classList.add('disabled');
        t.onclick = null;
    });

    const elapsed    = (Date.now() - questionStart) / 1000;
    const speedBonus = Math.max(0, Math.round((cfg.baseTime * 0.1 - elapsed) * cfg.speed));

    if (color.name === targetColor.name) {
        tile.classList.add('correct');
        let pts = cfg.correct + speedBonus;
        if (streak >= 3) pts = Math.round(pts * 1.2);
        score += pts; correct++; streak++;
        showFeedback('✅');
        showScorePopup('+' + pts, true);
    } else {
        tile.classList.add('wrong');
        document.querySelectorAll('.color-tile').forEach(function(t) {
            if (t.dataset.name === targetColor.name) t.classList.add('correct');
        });
        score = Math.max(0, score - cfg.wrong);
        wrong++;
        streak = 0;
        showFeedback('❌');
        showScorePopup('-' + cfg.wrong, false);
    }

    questionsDone++;
    updateStats();

    setTimeout(function() {
        if (questionsDone >= cfg.totalQ) {
            clearInterval(timerInterval);
            timerInterval = null;
            endGame();
        } else {
            nextQuestion();
        }
    }, 750);
}

function tick() {
    if (timeLeft <= 0) return;
    timeLeft--;
    totalTime++;
    updateStats();
    if (timeLeft <= 0) {
        clearInterval(timerInterval);
        timerInterval = null;
        endGame();
    }
}

function updateStats() {
    document.getElementById('scoreDisplay').textContent   = score;
    document.getElementById('qDoneDisplay').textContent  = questionsDone + ' / ' + cfg.totalQ;
    document.getElementById('correctDisplay').textContent = correct;
    document.getElementById('wrongDisplay').textContent  = wrong;
    var el = document.getElementById('timerDisplay');
    el.textContent = timeLeft;
    el.className = 'stat-value' + (timeLeft <= 5 ? ' timer-warn' : '');
}

function showFeedback(emoji) {
    var el = document.getElementById('feedbackEl');
    el.textContent = emoji;
    el.className = 'feedback show';
    setTimeout(function() { el.className = 'feedback'; }, 850);
}

function showScorePopup(text, positive) {
    var el = document.getElementById('scorePopup');
    el.textContent = text + ' pts';
    el.className = 'score-popup show ' + (positive ? 'plus' : 'minus');
    setTimeout(function() { el.className = 'score-popup'; }, 1200);
}

function endGame() {
    switchScreen('gameOverScreen');
    document.getElementById('finalScore').textContent   = score;
    document.getElementById('goEmoji').textContent      = score >= 150 ? '🏆' : score >= 80 ? '🎉' : score >= 40 ? '😊' : '😅';
    document.getElementById('scoreDetails').textContent = difficulty + ' • ' + correct + ' correct • ' + wrong + ' wrong • ' + totalTime + 's';

    var msgEl = document.getElementById('saveMsg');
    msgEl.className = 'save-msg';
    msgEl.textContent = '💾 Saving score…';

    var params = 'score=' + score + '&level=' + level + '&timeTaken=' + totalTime + '&difficulty=' + difficulty;

    fetch(CTX + '/score', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params
    })
    .then(function(res) {
        if (!res.ok) throw new Error('HTTP ' + res.status);
        return res.json();
    })
    .then(function(data) {
        if (data.status === 'success') {
            msgEl.className = 'save-msg ok';
            msgEl.textContent = '✅ Score saved! Your best: ' + data.bestScore + ' pts';
        } else {
            msgEl.className = 'save-msg err';
            msgEl.textContent = '⚠ ' + (data.message || 'Save failed');
        }
    })
    .catch(function(err) {
        msgEl.className = 'save-msg err';
        msgEl.textContent = '⚠ Save failed: ' + err.message;
    });
}

function backToDifficulty() { switchScreen('difficultyScreen'); }

function switchScreen(id) {
    ['difficultyScreen','gameScreen','gameOverScreen'].forEach(function(s) {
        document.getElementById(s).style.display = (s === id) ? 'block' : 'none';
    });
}
</script>
</body>
</html>
