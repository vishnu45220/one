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
  --bg:#0d0b0f;
  --bg-2:#151218;
  --bg-3:#1d1922;
  --ink:#f5f0ea;
  --muted:#a39a90;
  --line:rgba(255,255,255,.08);
  --accent:#ff7a59;
  --accent-2:#ffb347;
  --accent-glow:rgba(255,122,89,.35);
  --glass:rgba(255,255,255,.045);
  --radius:20px;
  --shadow:0 20px 60px rgba(0,0,0,.45);
  --ease:.35s cubic-bezier(.2,.7,.2,1);
}

*{margin:0;padding:0;box-sizing:border-box}
html{scroll-behavior:smooth}
body{
  font-family:'Inter',sans-serif;
  background:var(--bg);
  color:var(--ink);
  line-height:1.6;
  overflow-x:hidden;
  -webkit-font-smoothing:antialiased;
}
a{text-decoration:none;color:inherit}
img{max-width:100%;display:block}
button{font-family:inherit;cursor:pointer;border:none;background:none;color:inherit}

/* Animated ambient background */
body::before{
  content:'';
  position:fixed;inset:0;z-index:-1;
  background:
    radial-gradient(60vw 60vw at 80% -10%, rgba(255,122,89,.18), transparent 60%),
    radial-gradient(50vw 50vw at -10% 30%, rgba(255,179,71,.12), transparent 60%),
    radial-gradient(50vw 50vw at 50% 110%, rgba(120,90,255,.14), transparent 60%);
  animation:drift 18s ease-in-out infinite alternate;
}
@keyframes drift{
  0%{transform:translate3d(0,0,0)}
  100%{transform:translate3d(-3%,2%,0)}
}

.container{width:100%;max-width:1280px;margin:0 auto;padding:0 28px}
.section{padding:100px 0}

/* ========== HEADER ========== */
.header{
  position:sticky;top:0;z-index:100;
  background:rgba(13,11,15,.65);
  backdrop-filter:blur(18px) saturate(140%);
  border-bottom:1px solid var(--line);
}
.nav{display:flex;align-items:center;justify-content:space-between;height:78px;gap:24px}
.logo{
  font-family:'Playfair Display',serif;font-size:1.55rem;font-weight:700;
  letter-spacing:-.5px;display:flex;align-items:center;gap:8px;
}
.logo .dot{
  width:10px;height:10px;border-radius:50%;
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  box-shadow:0 0 18px var(--accent-glow);
}
.nav-links{display:flex;gap:36px;list-style:none}
.nav-links a{
  font-size:.9rem;font-weight:500;color:var(--muted);
  position:relative;padding:4px 0;transition:color var(--ease);
}
.nav-links a::after{
  content:'';position:absolute;left:0;bottom:-4px;width:0;height:2px;
  background:linear-gradient(90deg,var(--accent),var(--accent-2));
  border-radius:2px;transition:width var(--ease);
}
.nav-links a:hover{color:var(--ink)}
.nav-links a:hover::after{width:100%}
.nav-actions{display:flex;align-items:center;gap:10px}
.icon-btn{
  width:44px;height:44px;display:grid;place-items:center;border-radius:50%;
  background:var(--glass);border:1px solid var(--line);
  font-size:1rem;position:relative;
  transition:all var(--ease);
}
.icon-btn:hover{
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  border-color:transparent;transform:translateY(-2px);
  box-shadow:0 8px 24px var(--accent-glow);
}
.cart-badge{
  position:absolute;top:2px;right:2px;min-width:19px;height:19px;padding:0 5px;
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  color:#1a1010;font-size:.68rem;font-weight:700;border-radius:999px;
  display:grid;place-items:center;line-height:1;
  box-shadow:0 0 12px var(--accent-glow);
}
.menu-toggle{display:none}

/* ========== HERO ========== */
.hero{padding:90px 0 110px;position:relative}
.hero-grid{display:grid;grid-template-columns:1.05fr .95fr;gap:70px;align-items:center}
.eyebrow{
  display:inline-flex;align-items:center;gap:10px;
  font-size:.75rem;font-weight:600;letter-spacing:2px;text-transform:uppercase;
  color:var(--accent-2);margin-bottom:26px;
  padding:8px 16px;border-radius:999px;
  background:rgba(255,179,71,.08);border:1px solid rgba(255,179,71,.2);
}
.eyebrow i{font-size:.7rem}
.hero h1{
  font-family:'Playfair Display',serif;
  font-size:clamp(2.6rem,5.5vw,4.6rem);
  line-height:1.02;font-weight:700;letter-spacing:-2px;margin-bottom:24px;
}
.hero h1 em{
  font-style:italic;
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  -webkit-background-clip:text;background-clip:text;color:transparent;
}
.hero p{color:var(--muted);font-size:1.08rem;max-width:490px;margin-bottom:38px}
.hero-cta{display:flex;gap:14px;flex-wrap:wrap;margin-bottom:50px}
.btn{
  display:inline-flex;align-items:center;gap:10px;
  padding:16px 32px;border-radius:999px;
  font-weight:600;font-size:.95rem;
  transition:all var(--ease);
}
.btn-primary{
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  color:#1a1010;
  box-shadow:0 10px 30px var(--accent-glow);
}
.btn-primary:hover{transform:translateY(-3px);box-shadow:0 16px 40px var(--accent-glow)}
.btn-ghost{
  background:var(--glass);border:1px solid var(--line);color:var(--ink);
  backdrop-filter:blur(10px);
}
.btn-ghost:hover{border-color:rgba(255,255,255,.25);transform:translateY(-3px);background:rgba(255,255,255,.08)}

.hero-stats{display:flex;gap:44px;padding-top:30px;border-top:1px solid var(--line)}
.stat strong{
  display:block;font-family:'Playfair Display',serif;
  font-size:1.9rem;font-weight:700;line-height:1.2;
  background:linear-gradient(135deg,var(--ink),var(--accent-2));
  -webkit-background-clip:text;background-clip:text;color:transparent;
}
.stat span{font-size:.82rem;color:var(--muted)}

/* Hero visual - layered glass cards */
.hero-visual{position:relative;height:560px;perspective:1200px}
.hero-img{
  position:absolute;border-radius:24px;overflow:hidden;
  box-shadow:var(--shadow);
  border:1px solid var(--line);
}
.hero-img img{width:100%;height:100%;object-fit:cover;transition:transform .8s var(--ease)}
.hero-img:hover img{transform:scale(1.05)}
.hero-img.main{
  inset:0 0 0 30px;height:100%;
  box-shadow:0 30px 80px rgba(0,0,0,.6), 0 0 0 1px rgba(255,255,255,.06);
}
.hero-img.small{
  width:220px;height:220px;left:-10px;bottom:40px;
  border:4px solid var(--bg);
  box-shadow:0 20px 50px rgba(0,0,0,.6);
  animation:float 6s ease-in-out infinite;
}
@keyframes float{
  0%,100%{transform:translateY(0)}
  50%{transform:translateY(-14px)}
}
.hero-badge{
  position:absolute;top:30px;right:-8px;
  background:rgba(21,18,24,.85);
  backdrop-filter:blur(16px);
  border:1px solid var(--line);
  border-radius:16px;padding:14px 20px;
  display:flex;align-items:center;gap:12px;
  box-shadow:var(--shadow);
  font-size:.85rem;font-weight:600;
  animation:float 5s ease-in-out infinite reverse;
}
.hero-badge i{
  color:var(--accent);
  font-size:1.2rem;
  filter:drop-shadow(0 0 8px var(--accent-glow));
}
.hero-badge small{display:block;font-weight:400;color:var(--muted);font-size:.75rem}

/* ========== SECTION HEAD ========== */
.section-head{
  display:flex;align-items:flex-end;justify-content:space-between;
  margin-bottom:48px;gap:20px;
}
.section-head h2{
  font-family:'Playfair Display',serif;
  font-size:clamp(1.9rem,3.4vw,2.8rem);
  font-weight:700;letter-spacing:-1px;line-height:1.1;
}
.section-head p{color:var(--muted);font-size:.95rem;margin-top:8px}
.link-more{
  font-size:.9rem;font-weight:600;color:var(--accent-2);
  display:inline-flex;align-items:center;gap:6px;white-space:nowrap;
  transition:gap var(--ease);
}
.link-more:hover{gap:12px;color:var(--accent)}

/* ========== CATEGORIES ========== */
.categories{display:grid;grid-template-columns:repeat(4,1fr);gap:20px}
.category{
  position:relative;border-radius:var(--radius);overflow:hidden;
  aspect-ratio:4/5;cursor:pointer;
  border:1px solid var(--line);
  transition:transform var(--ease),box-shadow var(--ease);
}
.category:hover{transform:translateY(-6px);box-shadow:var(--shadow)}
.category img{width:100%;height:100%;object-fit:cover;transition:transform .7s var(--ease)}
.category:hover img{transform:scale(1.1)}
.category::after{
  content:'';position:absolute;inset:0;
  background:linear-gradient(to top,rgba(13,11,15,.92),transparent 55%);
}
.category-label{position:absolute;left:22px;bottom:20px;z-index:2}
.category-label strong{
  display:block;font-family:'Playfair Display',serif;
  font-size:1.3rem;font-weight:700;color:#fff;
}
.category-label span{font-size:.8rem;color:var(--muted)}

/* ========== PRODUCTS ========== */
.products{position:relative}
.products::before{
  content:'';position:absolute;inset:0;z-index:-1;
  background:linear-gradient(to bottom,transparent,var(--bg-2),transparent);
}
.product-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:22px}
.product-card{
  background:var(--glass);
  border:1px solid var(--line);
  border-radius:var(--radius);
  overflow:hidden;
  backdrop-filter:blur(10px);
  transition:all var(--ease);
  display:flex;flex-direction:column;
}
.product-card:hover{
  transform:translateY(-8px);
  border-color:rgba(255,122,89,.35);
  box-shadow:0 24px 60px rgba(0,0,0,.5), 0 0 0 1px rgba(255,122,89,.2);
}
.product-media{
  position:relative;aspect-ratio:1/1;overflow:hidden;
  background:var(--bg-3);
}
.product-media img{width:100%;height:100%;object-fit:cover;transition:transform .7s var(--ease)}
.product-card:hover .product-media img{transform:scale(1.08)}
.product-tag{
  position:absolute;top:12px;left:12px;
  background:rgba(13,11,15,.85);backdrop-filter:blur(10px);
  color:var(--ink);font-size:.68rem;font-weight:700;
  letter-spacing:.8px;text-transform:uppercase;
  padding:6px 12px;border-radius:999px;
  border:1px solid var(--line);
}
.product-tag.sale{
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  color:#1a1010;border-color:transparent;
}
.wish-btn{
  position:absolute;top:12px;right:12px;
  width:38px;height:38px;border-radius:50%;
  background:rgba(13,11,15,.7);backdrop-filter:blur(10px);
  border:1px solid var(--line);
  display:grid;place-items:center;font-size:.9rem;
  opacity:0;transform:translateY(-8px);
  transition:all var(--ease);
}
.product-card:hover .wish-btn{opacity:1;transform:translateY(0)}
.wish-btn:hover{color:var(--accent);border-color:rgba(255,122,89,.4)}
.product-info{padding:18px 20px 20px;display:flex;flex-direction:column;flex:1}
.product-cat{
  font-size:.7rem;font-weight:600;letter-spacing:1.2px;
  text-transform:uppercase;color:var(--accent-2);margin-bottom:6px;
}
.product-name{font-size:.98rem;font-weight:600;margin-bottom:10px;line-height:1.35}
.stars{color:#ffb347;font-size:.78rem;margin-bottom:12px;letter-spacing:1px}
.stars span{color:var(--muted);margin-left:6px}
.product-footer{display:flex;align-items:center;justify-content:space-between;margin-top:auto}
.price{font-weight:700;font-size:1.1rem}
.price del{font-weight:400;font-size:.82rem;color:var(--muted);margin-left:6px}
.add-btn{
  width:40px;height:40px;border-radius:50%;
  background:rgba(255,255,255,.06);border:1px solid var(--line);
  display:grid;place-items:center;font-size:.9rem;
  transition:all var(--ease);
}
.add-btn:hover{
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  color:#1a1010;border-color:transparent;
  transform:scale(1.1) rotate(90deg);
  box-shadow:0 8px 20px var(--accent-glow);
}

/* ========== PROMO ========== */
.promo-wrap{padding:0 0 100px}
.promo{
  background:linear-gradient(135deg,#2a1f2e,#1a1420 60%,#2a1f2e);
  border:1px solid var(--line);
  border-radius:28px;
  padding:64px 56px;
  display:grid;grid-template-columns:1fr auto;
  align-items:center;gap:40px;
  position:relative;overflow:hidden;
  box-shadow:var(--shadow);
}
.promo::before{
  content:'';position:absolute;right:-100px;top:-100px;
  width:400px;height:400px;
  background:radial-gradient(circle,rgba(255,122,89,.4),transparent 70%);
  animation:pulse 6s ease-in-out infinite;
}
.promo::after{
  content:'';position:absolute;left:-80px;bottom:-80px;
  width:300px;height:300px;
  background:radial-gradient(circle,rgba(255,179,71,.25),transparent 70%);
  animation:pulse 6s ease-in-out infinite reverse;
}
@keyframes pulse{
  0%,100%{transform:scale(1);opacity:.7}
  50%{transform:scale(1.15);opacity:1}
}
.promo h2{
  font-family:'Playfair Display',serif;
  font-size:clamp(1.8rem,3.2vw,2.6rem);
  font-weight:700;margin-bottom:12px;position:relative;letter-spacing:-1px;
}
.promo h2 em{
  font-style:italic;
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  -webkit-background-clip:text;background-clip:text;color:transparent;
}
.promo p{color:var(--muted);max-width:460px;position:relative}
.promo .btn-primary{position:relative;white-space:nowrap}

/* ========== NEWSLETTER ========== */
.newsletter{text-align:center;padding:80px 0 100px}
.newsletter h2{
  font-family:'Playfair Display',serif;
  font-size:clamp(1.8rem,3.2vw,2.6rem);margin-bottom:14px;letter-spacing:-1px;
}
.newsletter p{color:var(--muted);max-width:460px;margin:0 auto 32px}
.newsletter-form{
  display:flex;max-width:500px;margin:0 auto;
  background:var(--glass);
  border:1px solid var(--line);
  border-radius:999px;padding:6px;
  backdrop-filter:blur(12px);
  box-shadow:var(--shadow);
}
.newsletter-form input{
  flex:1;border:none;background:transparent;
  padding:14px 24px;font-family:inherit;font-size:.92rem;
  color:var(--ink);outline:none;
}
.newsletter-form input::placeholder{color:var(--muted)}
.newsletter-form button{
  padding:14px 28px;border-radius:999px;
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  color:#1a1010;font-weight:600;font-size:.9rem;
  transition:all var(--ease);
}
.newsletter-form button:hover{transform:translateY(-2px);box-shadow:0 8px 24px var(--accent-glow)}

/* ========== FOOTER ========== */
.footer{
  background:var(--bg-2);
  border-top:1px solid var(--line);
  padding:70px 0 32px;
}
.footer-grid{
  display:grid;grid-template-columns:1.5fr 1fr 1fr 1fr;
  gap:44px;margin-bottom:52px;
}
.footer-brand .logo{margin-bottom:16px}
.footer-brand p{color:var(--muted);font-size:.9rem;max-width:290px;margin-bottom:22px}
.socials{display:flex;gap:10px}
.socials a{
  width:40px;height:40px;border-radius:50%;
  background:var(--glass);border:1px solid var(--line);
  display:grid;place-items:center;font-size:.9rem;
  transition:all var(--ease);
}
.socials a:hover{
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  color:#1a1010;border-color:transparent;
  transform:translateY(-3px);
}
.footer-col h4{
  font-size:.8rem;font-weight:700;letter-spacing:1.4px;
  text-transform:uppercase;margin-bottom:20px;color:var(--ink);
}
.footer-col ul{list-style:none;display:grid;gap:12px}
.footer-col a{font-size:.9rem;color:var(--muted);transition:color var(--ease)}
.footer-col a:hover{color:var(--accent-2)}
.footer-bottom{
  border-top:1px solid var(--line);padding-top:26px;
  display:flex;justify-content:space-between;align-items:center;
  flex-wrap:wrap;gap:12px;font-size:.82rem;color:var(--muted);
}

/* ========== RESPONSIVE ========== */
@media (max-width:1024px){
  .hero-grid{grid-template-columns:1fr;gap:44px}
  .hero-visual{height:420px}
  .categories{grid-template-columns:repeat(2,1fr)}
  .product-grid{grid-template-columns:repeat(3,1fr)}
  .footer-grid{grid-template-columns:1fr 1fr}
}
@media (max-width:768px){
  .nav-links{display:none}
  .menu-toggle{display:grid}
  .section{padding:64px 0}
  .product-grid{grid-template-columns:repeat(2,1fr);gap:14px}
  .promo{grid-template-columns:1fr;padding:40px 28px;text-align:center}
  .promo p{margin:0 auto}
  .hero-stats{gap:26px}
  .hero-img.small{width:140px;height:140px;left:0}
  .hero-badge{right:0}
}
@media (max-width:480px){
  .categories{grid-template-columns:1fr}
  .product-grid{grid-template-columns:1fr}
  .footer-grid{grid-template-columns:1fr}
  .newsletter-form{flex-direction:column;border-radius:18px}
  .newsletter-form button{width:100%}
  .hero-stats{flex-wrap:wrap;gap:20px}
}
</style>
</head>
<body>

<!-- ========== HEADER ========== -->
<header class="header">
  <div class="container nav">
    <a href="#" class="logo"><span class="dot"></span>NexusShop</a>
    <ul class="nav-links">
      <li><a href="#products">Shop</a></li>
      <li><a href="#categories">Categories</a></li>
      <li><a href="#promo">Deals</a></li>
      <li><a href="#newsletter">About</a></li>
    </ul>
    <div class="nav-actions">
      <button class="icon-btn" aria-label="Search"><i class="fa-solid fa-magnifying-glass"></i></button>
      <button class="icon-btn" aria-label="Wishlist"><i class="fa-regular fa-heart"></i></button>
      <button class="icon-btn" aria-label="Cart">
        <i class="fa-solid fa-bag-shopping"></i>
        <span class="cart-badge">3</span>
      </button>
      <button class="icon-btn menu-toggle" aria-label="Menu"><i class="fa-solid fa-bars"></i></button>
    </div>
  </div>
</header>

<!-- ========== HERO ========== -->
<section class="hero">
  <div class="container hero-grid">
    <div class="hero-copy">
      <span class="eyebrow"><i class="fa-solid fa-sparkles"></i> New Season · 2026</span>
      <h1>Curated goods for the <em>modern</em> home.</h1>
      <p>Thoughtfully sourced essentials — from handcrafted furniture to everyday carry. Free shipping on orders over $80.</p>
      <div class="hero-cta">
        <a href="#products" class="btn btn-primary">Shop Collection <i class="fa-solid fa-arrow-right"></i></a>
        <a href="#categories" class="btn btn-ghost">Explore Categories</a>
      </div>
      <div class="hero-stats">
        <div class="stat"><strong>12k+</strong><span>Happy customers</span></div>
        <div class="stat"><strong>4.9/5</strong><span>Average rating</span></div>
        <div class="stat"><strong>48h</strong><span>Fast delivery</span></div>
      </div>
    </div>

    <div class="hero-visual">
      <div class="hero-img main">
        <img src="https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=900&q=80" alt="Modern interior">
      </div>
      <div class="hero-img small">
        <img src="https://images.unsplash.com/photo-1540932239986-30128078f3c5?w=400&q=80" alt="Ceramic vase">
      </div>
      <div class="hero-badge">
        <i class="fa-solid fa-truck-fast"></i>
        <div>Free Shipping<small>On orders over $80</small></div>
      </div>
    </div>
  </div>
</section>

<!-- ========== CATEGORIES ========== -->
<section class="section" id="categories">
  <div class="container">
    <div class="section-head">
      <div><h2>Shop by Category</h2><p>Find exactly what you need, faster.</p></div>
      <a href="#" class="link-more">View all <i class="fa-solid fa-arrow-right"></i></a>
    </div>
    <div class="categories">
      <a href="#" class="category">
        <img src="https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600&q=80" alt="Furniture">
        <div class="category-label"><strong>Furniture</strong><span>128 products</span></div>
      </a>
      <a href="#" class="category">
        <img src="https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=600&q=80" alt="Lighting">
        <div class="category-label"><strong>Lighting</strong><span>64 products</span></div>
      </a>
      <a href="#" class="category">
        <img src="https://images.unsplash.com/photo-1610701596007-11502861dcfa?w=600&q=80" alt="Decor">
        <div class="category-label"><strong>Decor</strong><span>92 products</span></div>
      </a>
      <a href="#" class="category">
        <img src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=600&q=80" alt="Accessories">
        <div class="category-label"><strong>Accessories</strong><span>47 products</span></div>
      </a>
    </div>
  </div>
</section>

<!-- ========== PRODUCTS ========== -->
<section class="section products" id="products">
  <div class="container">
    <div class="section-head">
      <div><h2>Featured Products</h2><p>Handpicked favourites from our latest drop.</p></div>
      <a href="#" class="link-more">See all products <i class="fa-solid fa-arrow-right"></i></a>
    </div>
    <div class="product-grid">
      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1503602642458-232111445657?w=600&q=80" alt="Oak chair">
          <span class="product-tag">New</span>
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Furniture</span>
          <h3 class="product-name">Oak Lounge Chair</h3>
          <div class="stars">★★★★★ <span>(48)</span></div>
          <div class="product-footer">
            <span class="price">$249</span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </article>

      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=600&q=80" alt="Pendant lamp">
          <span class="product-tag sale">-20%</span>
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Lighting</span>
          <h3 class="product-name">Brass Pendant Lamp</h3>
          <div class="stars">★★★★☆ <span>(31)</span></div>
          <div class="product-footer">
            <span class="price">$96 <del>$120</del></span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </article>

      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=600&q=80" alt="Vase">
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Decor</span>
          <h3 class="product-name">Matte Ceramic Vase</h3>
          <div class="stars">★★★★★ <span>(76)</span></div>
          <div class="product-footer">
            <span class="price">$42</span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </article>

      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1544816155-12df9643f363?w=600&q=80" alt="Bag">
          <span class="product-tag">New</span>
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Accessories</span>
          <h3 class="product-name">Leather Weekender Bag</h3>
          <div class="stars">★★★★☆ <span>(22)</span></div>
          <div class="product-footer">
            <span class="price">$189</span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </article>

      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=600&q=80" alt="Lamp">
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Lighting</span>
          <h3 class="product-name">Arched Table Lamp</h3>
          <div class="stars">★★★★★ <span>(54)</span></div>
          <div class="product-footer">
            <span class="price">$78</span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </article>

      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1592078615290-033ee584e267?w=600&q=80" alt="Table">
          <span class="product-tag sale">-15%</span>
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Furniture</span>
          <h3 class="product-name">Minimal Side Table</h3>
          <div class="stars">★★★★☆ <span>(19)</span></div>
          <div class="product-footer">
            <span class="price">$134 <del>$158</del></span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
          </div>
        </div>
      </article>

      <article class="product-card">
        <div class="product-media">
          <img src="https://images.unsplash.com/photo-1602874801006-e26c4c5b5b8a?w=600&q=80" alt="Candle">
          <button class="wish-btn"><i class="fa-regular fa-heart"></i></button>
        </div>
        <div class="product-info">
          <span class="product-cat">Decor</span>
          <h3 class="product-name">Soy Wax Candle Set</h3>
          <div class="stars">★★★★★ <span>(83)</span></div>
          <div class="product-footer">
            <span class="price">$28</span>
            <button class="add-btn"><i class="fa-solid fa-plus"></i></button>
         
