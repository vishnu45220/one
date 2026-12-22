<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Calm Friendly UI</title>
<style>
  :root {
    --bg: #FDFBFF;
    --ink: #2D2A3E;
    --muted: #8B869C;
    --lav: #A78BFA;
    --lav-soft: #EDE9FE;
    --mint: #6EE7B7;
    --mint-soft: #D1FAE5;
    --peach: #FDBA74;
    --peach-soft: #FFEDD5;
    --sky: #7DD3FC;
    --sky-soft: #E0F2FE;
    --radius: 24px;
    --shadow: 0 8px 24px rgba(167,139,250,0.12);
  }
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: "Segoe UI", system-ui, -apple-system, sans-serif;
    background: var(--bg);
    color: var(--ink);
    max-width: 440px;
    margin: 0 auto;
    min-height: 100vh;
    padding: 24px 20px 40px;
  }

  /* Greeting */
  .greet { margin-bottom: 20px; }
  .greet .wave { font-size: 1.6rem; }
  .greet h1 { font-size: 1.55rem; font-weight: 700; line-height: 1.3; margin-top: 4px; }
  .greet p { color: var(--muted); font-size: 0.92rem; margin-top: 4px; }

  /* Progress ring / steps */
  .steps {
    display: flex; gap: 8px; margin: 18px 0 22px;
  }
  .step {
    flex: 1; height: 6px; border-radius: 99px;
    background: var(--lav-soft);
    overflow: hidden;
  }
  .step.done { background: var(--lav); }
  .step-labels {
    display: flex; justify-content: space-between;
    font-size: 0.72rem; color: var(--muted); margin-top: 6px;
  }

  /* Segmented tabs */
  .tabs {
    display: flex; background: var(--lav-soft);
    border-radius: 99px; padding: 5px; margin-bottom: 22px;
  }
  .tab {
    flex: 1; text-align: center; padding: 10px;
    border-radius: 99px; font-size: 0.88rem; font-weight: 600;
    color: var(--muted); cursor: pointer; transition: all 0.25s;
  }
  .tab.active {
    background: #fff; color: var(--lav);
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
  }

  /* Bento grid */
  .bento {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
  }
  .tile {
    border-radius: var(--radius);
    padding: 18px;
    cursor: pointer;
    transition: transform 0.18s ease, box-shadow 0.18s ease;
    position: relative;
    overflow: hidden;
  }
  .tile:hover { transform: translateY(-3px); box-shadow: var(--shadow); }
  .tile:active { transform: scale(0.97); }
  .tile.wide { grid-column: span 2; }
  .tile .emoji { font-size: 1.8rem; display: block; margin-bottom: 10px; }
  .tile .label { font-weight: 700; font-size: 1rem; }
  .tile .meta { font-size: 0.8rem; color: var(--muted); margin-top: 3px; }

  .tile.lav { background: var(--lav-soft); }
  .tile.mint { background: var(--mint-soft); }
  .tile.peach { background: var(--peach-soft); }
  .tile.sky { background: var(--sky-soft); }

  .tile .badge {
    position: absolute; top: 14px; right: 14px;
    background: #fff; color: var(--ink);
    font-size: 0.72rem; font-weight: 700;
    padding: 3px 9px; border-radius: 99px;
  }

  /* Inline action card */
  .action-card {
    margin-top: 18px;
    background: linear-gradient(135deg, #A78BFA, #7DD3FC);
    border-radius: var(--radius);
    padding: 20px;
    color: #fff;
    display: flex; justify-content: space-between; align-items: center;
    cursor: pointer;
    transition: transform 0.15s;
  }
  .action-card:active { transform: scale(0.98); }
  .action-card h3 { font-size: 1.05rem; font-weight: 700; }
  .action-card p { font-size: 0.82rem; opacity: 0.9; margin-top: 4px; }
  .action-card .arrow {
    width: 42px; height: 42px; border-radius: 50%;
    background: rgba(255,255,255,0.25);
    display: grid; place-items: center;
    font-size: 1.2rem; flex-shrink: 0;
  }

  /* Bottom sheet */
  .sheet-overlay {
    position: fixed; inset: 0; background: rgba(45,42,62,0.4);
    opacity: 0; pointer-events: none; transition: opacity 0.3s;
    z-index: 10;
  }
  .sheet-overlay.open { opacity: 1; pointer-events: auto; }
  .sheet {
    position: fixed; bottom: 0; left: 50%; transform: translateX(-50%) translateY(100%);
    width: 100%; max-width: 440px;
    background: #fff;
    border-radius: 28px 28px 0 0;
    padding: 12px 22px 30px;
    transition: transform 0.35s cubic-bezier(.2,.9,.3,1);
    z-index: 11;
  }
  .sheet.open { transform: translateX(-50%) translateY(0); }
  .sheet .grabber {
    width: 42px; height: 5px; border-radius: 99px;
    background: #E5E1F0; margin: 0 auto 18px;
  }
  .sheet h2 { font-size: 1.2rem; margin-bottom: 6px; }
  .sheet p { color: var(--muted); font-size: 0.9rem; margin-bottom: 18px; }
  .sheet-btn {
    width: 100%; padding: 15px; border: none; border-radius: 16px;
    background: var(--lav); color: #fff;
    font-size: 1rem; font-weight: 700; cursor: pointer;
    transition: background 0.2s;
  }
  .sheet-btn:hover { background: #8B6BF0; }
  .sheet-close {
    text-align: center; margin-top: 14px;
    color: var(--muted); font-size: 0.9rem; cursor: pointer;
  }

  /* Inline toast */
  .inline-toast {
    position: fixed; bottom: 24px; left: 50%; transform: translateX(-50%) translateY(80px);
    background: var(--ink); color: #fff;
    padding: 12px 22px; border-radius: 99px;
    font-size: 0.88rem; font-weight: 600;
    opacity: 0; transition: all 0.35s cubic-bezier(.2,.9,.3,1);
    z-index: 20; white-space: nowrap;
  }
  .inline-toast.show { opacity: 1; transform: translateX(-50%) translateY(0); }
</style>
</head>
<body>

  <header class="greet">
    <span class="wave">🌤️</span>
    <h1>Hi, Alex</h1>
    <p>You have 3 things to wrap up today</p>
  </header>

  <!-- Guided progress -->
  <div class="steps">
    <div class="step done"></div>
    <div class="step done"></div>
    <div class="step"></div>
  </div>
  <div class="step-labels">
    <span>Setup</span><span>Profile</span><span>Done</span>
  </div>

  <!-- Segmented tabs -->
  <nav class="tabs">
    <div class="tab active" onclick="switchTab(this)">Today</div>
    <div class="tab" onclick="switchTab(this)">Week</div>
    <div class="tab" onclick="switchTab(this)">All</div>
  </nav>

  <!-- Bento grid -->
  <main class="bento">
    <div class="tile lav" onclick="openSheet('Tasks', 'You have 3 tasks due today. Want to view them?')">
      <span class="badge">3</span>
      <span class="emoji">📋</span>
      <div class="label">Tasks</div>
      <div class="meta">2 due soon</div>
    </div>

    <div class="tile mint" onclick="openSheet('Habits', 'You are on a 7-day streak. Keep going!')">
      <span class="emoji">🌱</span>
      <div class="label">Habits</div>
      <div class="meta">7-day streak</div>
    </div>

    <div class="tile peach" onclick="openSheet('Notes', 'You have 4 notes from this week.')">
      <span class="emoji">📝</span>
      <div class="label">Notes</div>
      <div class="meta">4 this week</div>
    </div>

    <div class="tile sky" onclick="openSheet('Focus', 'Start a 25-minute focus session?')">
      <span class="emoji">🎯</span>
      <div class="label">Focus</div>
      <div class="meta">Start session</div>
    </div>

    <div class="tile wide lav" onclick="openSheet('Mood', 'How are you feeling right now?')">
      <span class="emoji">💜</span>
      <div class="label">How are you feeling?</div>
      <div class="meta">Tap to log your mood</div>
    </div>
  </main>

  <!-- Action card -->
  <div class="action-card" onclick="openSheet('Quick Add', 'What would you like to add?')">
    <div>
      <h3>Quick add</h3>
      <p>Capture a thought in one tap</p>
    </div>
    <div class="arrow">＋</div>
  </div>

  <!-- Bottom sheet -->
  <div class="sheet-overlay" id="overlay" onclick="closeSheet()"></div>
  <div class="sheet" id="sheet">
    <div class="grabber"></div>
    <h2 id="sheetTitle">Title</h2>
    <p id="sheetDesc">Description</p>
    <button class="sheet-btn" onclick="closeSheet(); showToast('Done ✅')">Got it</button>
    <div class="sheet-close" onclick="closeSheet()">Maybe later</div>
  </div>

  <!-- Toast -->
  <div class="inline-toast" id="toast"></div>

<script>
  function switchTab(el) {
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    el.classList.add('active');
    showToast('Switched to ' + el.textContent);
  }

  function openSheet(title, desc) {
    document.getElementById('sheetTitle').textContent = title;
    document.getElementById('sheetDesc').textContent = desc;
    document.getElementById('overlay').classList.add('open');
    document.getElementById('sheet').classList.add('open');
  }

  function closeSheet() {
    document.getElementById('overlay').classList.remove('open');
    document.getElementById('sheet').classList.remove('open');
  }

  function showToast(msg) {
    const t = document.getElementById('toast');
    t.textContent = msg;
    t.classList.add('show');
    clearTimeout(window._timer);
    window._timer = setTimeout(() => t.classList.remove('show'), 1800);
  }
</script>
</body>
</html>
