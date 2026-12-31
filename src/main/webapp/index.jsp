<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>NexusShop — Modern E‑Commerce</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:ital,wght@0,600;0,700;1,600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

<style>
/* ========== ROOT ========== */
:root{
  --bg:#0b0a0d;
  --bg-2:#121017;
  --bg-3:#1a1720;
  --bg-4:#221e2a;
  --ink:#f6f1ea;
  --muted:#a89e93;
  --line:rgba(255,255,255,.09);
  --line-2:rgba(255,255,255,.16);
  --gold:#e8b04b;
  --gold-2:#f7d488;
  --rose:#ff6b6b;
  --sage:#7fd1ae;
  --radius:18px;
  --radius-sm:12px;
  --shadow:0 24px 60px -20px rgba(0,0,0,.7);
  --ease:cubic-bezier(.22,.61,.36,1);
}

*{box-sizing:border-box}
html{scroll-behavior:smooth}
body{
  margin:0;
  font-family:'Inter',system-ui,-apple-system,sans-serif;
  background:var(--bg);
  color:var(--ink);
  -webkit-font-smoothing:antialiased;
  line-height:1.55;
  overflow-x:hidden;
}
img{max-width:100%;display:block}
a{color:inherit;text-decoration:none}
button{font-family:inherit;cursor:pointer;border:none;background:none;color:inherit}
input,select{font-family:inherit}
h1,h2,h3,.serif{font-family:'Playfair Display',Georgia,serif;font-weight:700;letter-spacing:-.01em;margin:0}
p{margin:0}
::selection{background:var(--gold);color:#1a1408}

/* Scrollbar */
::-webkit-scrollbar{width:10px;height:10px}
::-webkit-scrollbar-track{background:var(--bg)}
::-webkit-scrollbar-thumb{background:var(--bg-4);border-radius:99px;border:2px solid var(--bg)}
::-webkit-scrollbar-thumb:hover{background:#2e2938}

/* ========== LAYOUT ========== */
.wrap{width:min(1240px,92vw);margin:0 auto}
.section{padding:96px 0}
.eyebrow{
  display:inline-flex;align-items:center;gap:8px;
  font-size:12px;font-weight:600;letter-spacing:.18em;text-transform:uppercase;
  color:var(--gold);
  padding:7px 14px;border:1px solid rgba(232,176,75,.28);
  border-radius:99px;background:rgba(232,176,75,.06);
}
.section-head{display:flex;align-items:flex-end;justify-content:space-between;gap:24px;flex-wrap:wrap;margin-bottom:44px}
.section-head h2{font-size:clamp(28px,4vw,44px);line-height:1.08;max-width:16ch}
.section-head p{color:var(--muted);max-width:46ch;margin-top:12px;font-size:15px}

/* ========== HEADER ========== */
header{
  position:sticky;top:0;z-index:900;
  backdrop-filter:blur(18px) saturate(140%);
  background:rgba(11,10,13,.72);
  border-bottom:1px solid var(--line);
  transition:background .3s var(--ease);
}
.nav{
  display:flex;align-items:center;justify-content:space-between;
  height:72px;gap:20px;
}
.logo{display:flex;align-items:center;gap:10px;font-family:'Playfair Display',serif;font-weight:700;font-size:22px;letter-spacing:-.02em}
.logo-mark{
  width:34px;height:34px;border-radius:10px;
  background:linear-gradient(135deg,var(--gold),#c9862a);
  display:grid;place-items:center;color:#1a1408;font-size:15px;
  box-shadow:0 6px 18px -4px rgba(232,176,75,.5);
}
.logo span{color:var(--gold)}
.nav-links{display:flex;gap:6px;align-items:center}
.nav-links a{
  padding:9px 15px;border-radius:99px;font-size:14px;font-weight:500;color:var(--muted);
  transition:.22s var(--ease);position:relative;
}
.nav-links a:hover,.nav-links a.active{color:var(--ink);background:var(--bg-3)}
.nav-actions{display:flex;align-items:center;gap:8px}
.icon-btn{
  width:42px;height:42px;border-radius:50%;display:grid;place-items:center;
  background:var(--bg-3);border:1px solid var(--line);font-size:15px;color:var(--ink);
  transition:.22s var(--ease);position:relative;
}
.icon-btn:hover{background:var(--bg-4);border-color:var(--line-2);transform:translateY(-1px)}
.cart-count{
  position:absolute;top:-4px;right:-4px;min-width:19px;height:19px;padding:0 5px;
  background:var(--rose);color:#fff;font-size:11px;font-weight:700;border-radius:99px;
  display:grid;place-items:center;border:2px solid var(--bg);
  transform:scale(0);transition:transform .3s var(--ease);
}
.cart-count.show{transform:scale(1)}

/* ========== HERO ========== */
.hero{
  position:relative;padding:80px 0 96px;overflow:hidden;
  border-bottom:1px solid var(--line);
}
.hero::before{
  content:"";position:absolute;inset:0;
  background:
    radial-gradient(900px 500px at 78% -10%,rgba(232,176,75,.16),transparent 60%),
    radial-gradient(700px 500px at 10% 110%,rgba(255,107,107,.10),transparent 60%);
  pointer-events:none;
}
.hero-inner{
  position:relative;display:grid;grid-template-columns:1.05fr .95fr;
  gap:56px;align-items:center;
}
.hero h1{font-size:clamp(38px,6.2vw,68px);line-height:1.02;margin:20px 0 18px}
.hero h1 em{font-style:italic;color:var(--gold)}
.hero-lead{color:var(--muted);font-size:17px;max-width:44ch;margin-bottom:32px}
.hero-actions{display:flex;gap:12px;flex-wrap:wrap;margin-bottom:36px}
.btn{
  display:inline-flex;align-items:center;justify-content:center;gap:9px;
  padding:15px 26px;border-radius:99px;font-size:14.5px;font-weight:600;
  transition:.24s var(--ease);white-space:nowrap;
}
.btn-primary{background:linear-gradient(135deg,var(--gold),#d1942f);color:#1a1408;box-shadow:0 14px 34px -12px rgba(232,176,75,.65)}
.btn-primary:hover{transform:translateY(-2px);box-shadow:0 20px 44px -12px rgba(232,176,75,.75)}
.btn-ghost{background:var(--bg-3);border:1px solid var(--line);color:var(--ink)}
.btn-ghost:hover{background:var(--bg-4);border-color:var(--line-2);transform:translateY(-2px)}
.hero-stats{display:flex;gap:34px;flex-wrap:wrap}
.hero-stats .stat b{display:block;font-family:'Playfair Display',serif;font-size:30px;color:var(--gold);line-height:1}
.hero-stats .stat span{font-size:12.5px;color:var(--muted);letter-spacing:.04em}

/* Hero visual */
.hero-visual{position:relative;height:520px}
.hero-card{
  position:absolute;border-radius:24px;overflow:hidden;
  box-shadow:var(--shadow);border:1px solid var(--line-2);
  background:var(--bg-3);
}
.hero-card img{width:100%;height:100%;object-fit:cover}
.hc-1{width:62%;height:74%;top:0;right:0;animation:float 7s var(--ease) infinite}
.hc-2{width:46%;height:52%;bottom:0;left:0;animation:float 7s var(--ease) infinite .8s}
.hc-3{width:32%;height:32%;bottom:14%;right:12%;border-radius:20px;animation:float 7s var(--ease) infinite 1.6s}
@keyframes float{0%,100%{transform:translateY(0)}50%{transform:translateY(-14px)}}
.hero-badge{
  position:absolute;top:14%;left:4%;
  background:rgba(18,16,23,.86);backdrop-filter:blur(14px);
  border:1px solid var(--line-2);border-radius:16px;padding:12px 16px;
  display:flex;align-items:center;gap:12px;z-index:3;
  box-shadow:0 14px 34px -12px rgba(0,0,0,.7);
}
.hero-badge .b-ico{width:38px;height:38px;border-radius:11px;background:rgba(127,209,174,.14);color:var(--sage);display:grid;place-items:center;font-size:15px}
.hero-badge b{display:block;font-size:13.5px}
.hero-badge span{font-size:11.5px;color:var(--muted)}

/* ========== MARQUEE ========== */
.marquee{
  border-bottom:1px solid var(--line);padding:22px 0;overflow:hidden;
  background:var(--bg-2);
}
.marquee-track{display:flex;gap:60px;width:max-content;animation:scroll 26s linear infinite}
.marquee-track span{
  display:flex;align-items:center;gap:10px;font-size:13px;font-weight:600;
  letter-spacing:.12em;text-transform:uppercase;color:var(--muted);white-space:nowrap;
}
.marquee-track i{color:var(--gold)}
@keyframes scroll{to{transform:translateX(-50%)}}

/* ========== TOOLBAR ========== */
.toolbar{display:flex;gap:14px;align-items:center;flex-wrap:wrap;margin-bottom:34px}
.search{
  flex:1;min-width:240px;position:relative;
}
.search i{position:absolute;left:16px;top:50%;transform:translateY(-50%);color:var(--muted);font-size:14px}
.search input{
  width:100%;padding:13px 16px 13px 42px;border-radius:99px;
  background:var(--bg-3);border:1px solid var(--line);color:var(--ink);font-size:14px;
  outline:none;transition:.22s var(--ease);
}
.search input:focus{border-color:rgba(232,176,75,.5);background:var(--bg-4);box-shadow:0 0 0 4px rgba(232,176,75,.08)}
.chips{display:flex;gap:8px;flex-wrap:wrap}
.chip{
  padding:10px 18px;border-radius:99px;font-size:13px;font-weight:600;
  background:var(--bg-3);border:1px solid var(--line);color:var(--muted);
  transition:.22s var(--ease);
}
.chip:hover{color:var(--ink);border-color:var(--line-2)}
.chip.active{background:var(--gold);color:#1a1408;border-color:var(--gold)}
select.sort{
  padding:13px 40px 13px 18px;border-radius:99px;background:var(--bg-3);
  border:1px solid var(--line);color:var(--ink);font-size:13.5px;font-weight:500;outline:none;
  appearance:none;cursor:pointer;
  background-image:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='%23a89e93'><path d='M2 4l4 4 4-4z'/></svg>");
  background-repeat:no-repeat;background-position:right 16px center;
}
select.sort:focus{border-color:rgba(232,176,75,.5)}

/* ========== PRODUCT GRID ========== */
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:22px}
.card{
  position:relative;background:var(--bg-2);border:1px solid var(--line);
  border-radius:var(--radius);overflow:hidden;
  transition:.3s var(--ease);display:flex;flex-direction:column;
}
.card:hover{border-color:var(--line-2);transform:translateY(-6px);box-shadow:0 28px 60px -24px rgba(0,0,0,.8)}
.card-media{position:relative;aspect-ratio:1/1.05;overflow:hidden;background:var(--bg-3)}
.card-media img{width:100%;height:100%;object-fit:cover;transition:transform .6s var(--ease)}
.card:hover .card-media img{transform:scale(1.07)}
.badge{
  position:absolute;top:14px;left:14px;z-index:2;
  padding:6px 12px;border-radius:99px;font-size:11px;font-weight:700;
  letter-spacing:.06em;text-transform:uppercase;backdrop-filter:blur(10px);
}
.badge-new{background:rgba(127,209,174,.9);color:#0c2b1f}
.badge-sale{background:rgba(255,107,107,.92);color:#2b0c0c}
.badge-hot{background:rgba(232,176,75,.94);color:#1a1408}
.wish{
  position:absolute;top:12px;right:12px;z-index:2;width:38px;height:38px;border-radius:50%;
  background:rgba(11,10,13,.6);backdrop-filter:blur(10px);border:1px solid var(--line-2);
  display:grid;place-items:center;font-size:14px;color:#fff;transition:.22s var(--ease);
}
.wish:hover{background:var(--rose);border-color:var(--rose);transform:scale(1.08)}
.wish.active{background:var(--rose);border-color:var(--rose)}
.quick-add{
  position:absolute;left:14px;right:14px;bottom:14px;z-index:2;
  padding:12px;border-radius:12px;background:rgba(246,241,234,.96);color:#161310;
  font-size:13px;font-weight:700;display:flex;align-items:center;justify-content:center;gap:8px;
  transform:translateY(120%);opacity:0;transition:.3s var(--ease);
}
.card:hover .quick-add{transform:translateY(0);opacity:1}
.quick-add:hover{background:var(--gold)}
.card-body{padding:18px 18px 20px;display:flex;flex-direction:column;gap:8px;flex:1}
.card-cat{font-size:11.5px;font-weight:600;letter-spacing:.14em;text-transform:uppercase;color:var(--gold)}
.card-title{font-size:16px;font-weight:600;line-height:1.3}
.card-rating{display:flex;align-items:center;gap:6px;font-size:12.5px;color:var(--muted)}
.card-rating i{color:var(--gold);font-size:11px}
.card-foot{display:flex;align-items:center;justify-content:space-between;margin-top:auto;padding-top:8px}
.price{font-family:'Playfair Display',serif;font-size:21px;font-weight:700;color:var(--ink)}
.price-old{font-size:13px;color:var(--muted);text-decoration:line-through;margin-left:8px}
.add-btn{
  width:40px;height:40px;border-radius:12px;background:var(--bg-4);
  border:1px solid var(--line);display:grid;place-items:center;font-size:14px;
  transition:.22s var(--ease);
}
.add-btn:hover{background:var(--gold);color:#1a1408;border-color:var(--gold);transform:scale(1.06)}

/* ========== FEATURES ========== */
.features{
  display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;
}
.feature{
  padding:26px;border-radius:var(--radius);background:var(--bg-2);
  border:1px solid var(--line);transition:.28s var(--ease);
}
.feature:hover{border-color:var(--line-2);background:var(--bg-3);transform:translateY(-4px)}
.feature-ico{
  width:46px;height:46px;border-radius:13px;display:grid;place-items:center;
  font-size:17px;margin-bottom:16px;background:rgba(232,176,75,.12);color:var(--gold);
}
.feature h3{font-size:16.5px;margin-bottom:7px}
.feature p{font-size:13.5px;color:var(--muted);line-height:1.55}

/* ========== CTA BANNER ========== */
.cta{
  position:relative;border-radius:28px;overflow:hidden;
  border:1px solid var(--line-2);
  background:
    radial-gradient(700px 380px at 80% 0%,rgba(232,176,75,.22),transparent 60%),
    linear-gradient(135deg,var(--bg-3),var(--bg-2));
  padding:64px 56px;
  display:grid;grid-template-columns:1.1fr .9fr;gap:40px;align-items:center;
}
.cta h2{font-size:clamp(28px,4vw,42px);line-height:1.08;margin-bottom:14px}
.cta p{color:var(--muted);max-width:44ch;margin-bottom:28px}
.cta-form{display:flex;gap:10px;flex-wrap:wrap}
.cta-form input{
  flex:1;min-width:220px;padding:15px 20px;border-radius:99px;
  background:rgba(11,10,13,.6);border:1px solid var(--line-2);color:var(--ink);
  font-size:14px;outline:none;
}
.cta-form input:focus{border-color:var(--gold)}
.cta-art{
  height:240px;border-radius:20px;overflow:hidden;border:1px solid var(--line-2);
  box-shadow:var(--shadow);
}
.cta-art img{width:100%;height:100%;object-fit:cover}

/* ========== FOOTER ========== */
footer{border-top:1px solid var(--line);padding:64px 0 32px;background:var(--bg-2)}
.foot-grid{display:grid;grid-template-columns:1.6fr 1fr 1fr 1fr;gap:40px;margin-bottom:44px}
.foot-brand p{color:var(--muted);font-size:13.5px;max-width:32ch;margin:14px 0 20px}
.socials{display:flex;gap:9px}
.socials a{
  width:38px;height:38px;border-radius:50%;display:grid;place-items:center;
  background:var(--bg-3);border:1px solid var(--line);font-size:14px;color:var(--muted);
  transition:.22s var(--ease);
}
.socials a:hover{background:var(--gold);color:#1a1408;border-color:var(--gold);transform:translateY(-2px)}
.foot-col h4{font-size:12.5px;letter-spacing:.14em;text-transform:uppercase;color:var(--gold);margin-bottom:16px;font-family:'Inter',sans-serif;font-weight:700}
.foot-col a{display:block;font-size:13.5px;color:var(--muted);padding:5px 0;transition:.2s}
.foot-col a:hover{color:var(--ink);padding-left:5px}
.foot-bottom{
  display:flex;justify-content:space-between;align-items:center;gap:16px;flex-wrap:wrap;
  padding-top:26px;border-top:1px solid var(--line);font-size:12.5px;color:var(--muted);
}

/* ========== CART DRAWER ========== */
.overlay{
  position:fixed;inset:0;background:rgba(0,0,0,.6);backdrop-filter:blur(4px);
  opacity:0;pointer-events:none;transition:.35s var(--ease);z-index:990;
}
.overlay.open{opacity:1;pointer-events:auto}
.drawer{
  position:fixed;top:0;right:0;height:100%;width:min(430px,92vw);z-index:1000;
  background:var(--bg-2);border-left:1px solid var(--line);
  transform:translateX(100%);transition:transform .4s var(--ease);
  display:flex;flex-direction:column;box-shadow:-30px 0 80px -30px rgba(0,0,0,.8);
}
.drawer.open{transform:translateX(0)}
.drawer-head{
  display:flex;align-items:center;justify-content:space-between;
  padding:22px 24px;border-bottom:1px solid var(--line);
}
.drawer-head h3{font-size:20px}
.drawer-head .icon-btn{width:38px;height:38px}
.drawer-body{flex:1;overflow-y:auto;padding:20px 24px;display:flex;flex-direction:column;gap:14px}
.cart-empty{
  flex:1;display:flex;flex-direction:column;align-items:center;justify-content:center;
  gap:14px;color:var(--muted);text-align:center;padding:40px 20px;
}
.cart-empty i{font-size:44px;color:var(--bg-4)}
.cart-item{
  display:grid;grid-template-columns:74px 1fr auto;gap:14px;align-items:center;
  padding:12px;border-radius:14px;background:var(--bg-3);border:1px solid var(--line);
}
.cart-item img{width:74px;height:74px;border-radius:10px;object-fit:cover}
.cart-item h4{font-size:14px;font-weight:600;margin-bottom:4px}
.cart-item .ci-price{font-size:13.5px;color:var(--gold);font-weight:600}
.qty{display:flex;align-items:center;gap:8px;margin-top:6px}
.qty button{
  width:24px;height:24px;border-radius:7px;background:var(--bg-4);
  border:1px solid var(--line);display:grid;place-items:center;font-size:11px;
  transition:.2s;
}
.qty button:hover{background:var(--gold);color:#1a1408}
.qty span{font-size:13px;font-weight:600;min-width:18px;text-align:center}
.ci-remove{color:var(--muted);font-size:13px;padding:8px;transition:.2s}
.ci-remove:hover{color:var(--rose)}
.drawer-foot{padding:20px 24px;border-top:1px solid var(--line);background:var(--bg-3)}
.drawer-total{display:flex;justify-content:space-between;align-items:center;margin-bottom:16px}
.drawer-total span{color:var(--muted);font-size:13.5px}
.drawer-total b{font-family:'Playfair Display',serif;font-size:26px;color:var(--gold)}
.drawer-foot .btn{width:100%}

/* ========== TOAST ========== */
.toast{
  position:fixed;bottom:28px;left:50%;transform:translate(-50%,140%);
  background:var(--bg-4);border:1px solid var(--line-2);border-radius:14px;
  padding:14px 22px;display:flex;align-items:center;gap:10px;
  font-size:13.5px;font-weight:500;z-index:1100;
  box-shadow:0 20px 50px -18px rgba(0,0,0,.8);
  transition:transform .4s var(--ease);
}
.toast.show{transform:translate(-50%,0)}
.toast i{color:var(--sage)}

/* ========== REVEAL ========== */
.reveal{opacity:0;transform:translateY(26px);transition:opacity .7s var(--ease),transform .7s var(--ease)}
.reveal.in{opacity:1;transform:none}

/* ========== RESPONSIVE ========== */
@media(max-width:960px){
  .hero-inner{grid-template-columns:1fr;gap:48px}
  .hero-visual{height:420px}
  .cta{grid-template-columns:1fr;padding:44px 32px}
  .cta-art{height:200px}
  .foot-grid{grid-template-columns:1fr 1fr;gap:32px}
  .nav-links{display:none}
}
@media(max-width:620px){
  .section{padding:64px 0}
  .hero{padding:52px 0 64px}
  .hero-visual{height:340px}
  .hero-stats{gap:22px}
  .hero-stats .stat b{font-size:24px}
  .grid{grid-template-columns:repeat(auto-fill,minmax(160px,1fr));gap:14px}
  .card-body{padding:14px}
  .card-title{font-size:14px}
  .price{font-size:17px}
  .quick-add{display:none}
  .toolbar{gap:10px}
  .foot-grid{grid-template-columns:1fr}
  .cta{padding:36px 22px;border-radius:22px}
}
</style>
</head>
<body>

<!-- ================= HEADER ================= -->
<header>
  <div class="wrap nav">
    <a href="#" class="logo">
      <span class="logo-mark"><i class="fa-solid fa-bag-shopping"></i></span>
      Nexus<span>Shop</span>
    </a>
    <nav class="nav-links">
      <a href="#shop" class="active">Shop</a>
      <a href="#features">Features</a>
      <a href="#deals">Deals</a>
      <a href="#about">About</a>
    </nav>
    <div class="nav-actions">
      <button class="icon-btn" aria-label="Search" onclick="focusSearch()"><i class="fa-solid fa-magnifying-glass"></i></button>
      <button class="icon-btn" aria-label="Wishlist"><i class="fa-regular fa-heart"></i></button>
      <button class="icon-btn" aria-label="Cart" onclick="openCart()">
        <i class="fa-solid fa-cart-shopping"></i>
        <span class="cart-count" id="cartCount">0</span>
      </button>
    </div>
  </div>
</header>

<!-- ================= HERO ================= -->
<section class="hero">
  <div class="wrap hero-inner">
    <div class="hero-copy">
      <span class="eyebrow"><i class="fa-solid fa-sparkles"></i> New Season 2025</span>
      <h1>Objects of <em>quiet</em> luxury, chosen with care.</h1>
      <p class="hero-lead">A curated edit of everyday essentials — elevated materials, honest pricing, and delivery that actually arrives on time.</p>
      <div class="hero-actions">
        <a href="#shop" class="btn btn-primary"><i class="fa-solid fa-bag-shopping"></i> Shop the edit</a>
        <a href="#deals" class="btn btn-ghost"><i class="fa-solid fa-tag"></i> View deals</a>
      </div>
      <div class="hero-stats">
        <div class="stat"><b>12k+</b><span>Happy customers</span></div>
        <div class="stat"><b>4.9★</b><span>Average rating</span></div>
        <div class="stat"><b>48h</b><span>Fast delivery</span></div>
      </div>
    </div>
    <div class="hero-visual">
      <div class="hero-card hc-1"><img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80" alt="Wristwatch"></div>
      <div class="hero-card hc-2"><img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80" alt="Sneaker"></div>
      <div class="hero-card hc-3"><img src="https://images.unsplash.com/photo-1572635196237-14b3f281503f?auto=format&fit=crop&w=800&q=80" alt="Sunglasses"></div>
      <div class="hero-badge">
        <div class="b-ico"><i class="fa-solid fa-truck-fast"></i></div>
        <div><b>Free shipping</b><span>On orders over $99</span></div>
      </div>
    </div>
  </div>
</section>

<!-- ================= MARQUEE ================= -->
<div class="marquee">
  <div class="marquee-track">
    <span><i class="fa-solid fa-star"></i> Curated quality</span>
    <span><i class="fa-solid fa-leaf"></i> Sustainable materials</span>
    <span><i class="fa-solid fa-shield-halved"></i> 2-year warranty</span>
    <span><i class="fa-solid fa-rotate-left"></i> 30-day returns</span>
    <span><i class="fa-solid fa-headset"></i> 24/7 support</span>
    <span><i class="fa-solid fa-star"></i> Curated quality</span>
    <span><i class="fa-solid fa-leaf"></i> Sustainable materials</span>
    <span><i class="fa-solid fa-shield-halved"></i> 2-year warranty</span>
    <span><i class="fa-solid fa-rotate-left"></i> 30-day returns</span>
    <span><i class="fa-solid fa-headset"></i> 24/7 support</span>
  </div>
</div>

<!-- ================= SHOP ================= -->
<section class="section" id="shop">
  <div class="wrap">
    <div class="section-head reveal">
      <div>
        <span class="eyebrow"><i class="fa-solid fa-gem"></i> The Collection</span>
        <h2>Featured products</h2>
        <p>Hand-picked pieces that balance form and function — updated every week.</p>
      </div>
    </div>

    <div class="toolbar reveal">
      <div class="search">
        <i class="fa-solid fa-magnifying-glass"></i>
        <input type="text" id="searchInput" placeholder="Search products…" aria-label="Search products">
      </div>
      <div class="chips" id="chips">
        <button class="chip active" data-cat="all">All</button>
        <button class="chip" data-cat="accessories">Accessories</button>
        <button class="chip" data-cat="footwear">Footwear</button>
        <button class="chip" data-cat="tech">Tech</button>
        <button class="chip" data-cat="lifestyle">Lifestyle</button>
      </div>
      <select class="sort" id="sortSelect" aria-label="Sort products">
        <option value="featured">Sort: Featured</option>
        <option value="low">Price: Low → High</option>
        <option value="high">Price: High → Low</option>
        <option value="rating">Top rated</option>
      </select>
    </div>

    <div class="grid" id="grid"></div>
  </div>
</section>

<!-- ================= FEATURES ================= -->
<section class="section" id="features" style="padding-top:0">
  <div class="wrap">
    <div class="section-head reveal">
      <div>
        <span class="eyebrow"><i class="fa-solid fa-bolt"></i> Why NexusShop</span>
        <h2>Built for people who value time</h2>
      </div>
    </div>
    <div class="features">
      <div class="feature reveal">
        <div class="feature-ico"><i class="fa-solid fa-truck-fast"></i></div>
        <h3>48-hour delivery</h3>
        <p>Dispatch within 24 hours, tracked every step of the way to your door.</p>
        </div>
      <div class="feature reveal">
       
      
