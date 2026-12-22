<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Friendly App UI</title>
<style>
  :root {
    --primary: #4F46E5;
    --primary-hover: #4338CA;
    --bg: #F9FAFB;
    --card: #FFFFFF;
    --text: #111827;
    --muted: #6B7280;
    --border: #E5E7EB;
    --success: #10B981;
    --radius: 14px;
    --shadow: 0 2px 12px rgba(0,0,0,0.06);
  }
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    background: var(--bg);
    color: var(--text);
    max-width: 480px;
    margin: 0 auto;
    min-height: 100vh;
    padding-bottom: 80px;
  }

  /* Header */
  .header {
    padding: 20px 20px 12px;
    display: flex;
    justify-content: space-between;
    align-items: center;
  }
  .header h1 { font-size: 1.4rem; font-weight: 700; }
  .avatar {
    width: 40px; height: 40px; border-radius: 50%;
    background: var(--primary); color: #fff;
    display: grid; place-items: center; font-weight: 600;
  }

  /* Search */
  .search {
    margin: 0 20px 16px;
    position: relative;
  }
  .search input {
    width: 100%;
    padding: 14px 16px 14px 44px;
    border: 1px solid var(--border);
    border-radius: var(--radius);
    font-size: 1rem;
    background: var(--card);
    outline: none;
    transition: border 0.2s;
  }
  .search input:focus { border-color: var(--primary); }
  .search::before {
    content: "🔍";
    position: absolute; left: 16px; top: 50%;
    transform: translateY(-50%);
    font-size: 1rem;
  }

  /* Cards */
  .card {
    background: var(--card);
    border-radius: var(--radius);
    padding: 16px;
    margin: 0 20px 12px;
    box-shadow: var(--shadow);
    display: flex;
    align-items: center;
    gap: 14px;
    cursor: pointer;
    transition: transform 0.15s, box-shadow 0.15s;
  }
  .card:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0,0,0,0.1); }
  .card:active { transform: scale(0.98); }
  .icon {
    width: 48px; height: 48px; border-radius: 12px;
    display: grid; place-items: center;
    font-size: 1.4rem;
    flex-shrink: 0;
  }
  .card-body { flex: 1; }
  .card-title { font-weight: 600; font-size: 1rem; }
  .card-sub { color: var(--muted); font-size: 0.85rem; margin-top: 2px; }
  .chevron { color: var(--muted); font-size: 1.2rem; }

  /* Empty state */
  .empty {
    text-align: center; padding: 60px 20px; color: var(--muted);
  }
  .empty .emoji { font-size: 3rem; margin-bottom: 12px; }
  .empty h3 { color: var(--text); margin-bottom: 6px; }

  /* Primary button */
  .btn {
    display: block; width: calc(100% - 40px);
    margin: 20px auto 0;
    padding: 16px;
    background: var(--primary);
    color: #fff;
    border: none;
    border-radius: var(--radius);
    font-size: 1rem;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.2s, transform 0.1s;
  }
  .btn:hover { background: var(--primary-hover); }
  .btn:active { transform: scale(0.98); }

  /* Bottom nav */
  .nav {
    position: fixed; bottom: 0; left: 50%; transform: translateX(-50%);
    width: 100%; max-width: 480px;
    background: var(--card);
    border-top: 1px solid var(--border);
    display: flex; justify-content: space-around;
    padding: 10px 0 14px;
    box-shadow: 0 -4px 16px rgba(0,0,0,0.04);
  }
  .nav-item {
    display: flex; flex-direction: column; align-items: center;
    gap: 4px; font-size: 0.7rem; color: var(--muted);
    cursor: pointer; padding: 6px 12px; border-radius: 8px;
    transition: color 0.2s;
  }
  .nav-item.active { color: var(--primary); font-weight: 600; }
  .nav-item .nav-icon { font-size: 1.3rem; }

  /* Toast */
  .toast {
    position: fixed; bottom: 90px; left: 50%; transform: translateX(-50%) translateY(20px);
    background: var(--success); color: #fff;
    padding: 12px 20px; border-radius: 10px;
    font-size: 0.9rem; font-weight: 500;
    opacity: 0; pointer-events: none;
    transition: opacity 0.3s, transform 0.3s;
    box-shadow: 0 6px 20px rgba(16,185,129,0.4);
  }
  .toast.show { opacity: 1; transform: translateX(-50%) translateY(0); }
</style>
</head>
<body>

  <header class="header">
    <h1>Good morning 👋</h1>
    <div class="avatar">A</div>
  </header>

  <div class="search">
    <input type="text" id="searchInput" placeholder="Search anything...">
  </div>

  <main id="list">
    <div class="card" onclick="showToast('Opened Tasks')">
      <div class="icon" style="background:#EEF2FF;">📋</div>
      <div class="card-body">
        <div class="card-title">Tasks</div>
        <div class="card-sub">3 pending items</div>
      </div>
      <div class="chevron">›</div>
    </div>

    <div class="card" onclick="showToast('Opened Messages')">
      <div class="icon" style="background:#ECFDF5;">💬</div>
      <div class="card-body">
        <div class="card-title">Messages</div>
        <div class="card-sub">2 unread conversations</div>
      </div>
      <div class="chevron">›</div>
    </div>

    <div class="card" onclick="showToast('Opened Calendar')">
      <div class="icon" style="background:#FEF3C7;">📅</div>
      <div class="card-body">
        <div class="card-title">Calendar</div>
        <div class="card-sub">Next event at 2:00 PM</div>
      </div>
      <div class="chevron">›</div>
    </div>
  </main>

  <button class="btn" onclick="showToast('New item created ✅')">+ Create New</button>

  <nav class="nav">
    <div class="nav-item active"><span class="nav-icon">🏠</span>Home</div>
    <div class="nav-item"><span class="nav-icon">🔍</span>Explore</div>
    <div class="nav-item"><span class="nav-icon">🔔</span>Alerts</div>
    <div class="nav-item"><span class="nav-icon">👤</span>Profile</div>
  </nav>

  <div class="toast" id="toast"></div>

<script>
  function showToast(msg) {
    const t = document.getElementById('toast');
    t.textContent = msg;
    t.classList.add('show');
    clearTimeout(window._toastTimer);
    window._toastTimer = setTimeout(() => t.classList.remove('show'), 2000);
  }

  // Live search filter
  document.getElementById('searchInput').addEventListener('input', (e) => {
    const q = e.target.value.toLowerCase();
    document.querySelectorAll('#list .card').forEach(card => {
      card.style.display = card.textContent.toLowerCase().includes(q) ? 'flex' : 'none';
    });
  });
</script>
</body>
</html>
