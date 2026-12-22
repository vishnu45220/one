<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Modern E‑Commerce</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        /* ========== ROOT VARIABLES ========== */
        :root {
            --bg: #f7f4ef;
            --bg-card: #ffffff;
            --bg-soft: #efe9e1;
            --primary: #1f1b16;
            --primary-soft: #3a332c;
            --muted: #8a8076;
            --accent: #c8553d;
            --accent-soft: #e8b4a6;
            --border: #e2d9ce;
            --radius: 14px;
            --shadow: 0 8px 30px rgba(31, 27, 22, 0.07);
            --shadow-hover: 0 16px 40px rgba(31, 27, 22, 0.12);
            --transition: 0.25s ease;
        }

        /* ========== RESET ========== */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html { scroll-behavior: smooth; }
        body {
            font-family: 'Inter', sans-serif;
            background: var(--bg);
            color: var(--primary);
            line-height: 1.6;
            -webkit-font-smoothing: antialiased;
        }
        a { text-decoration: none; color: inherit; }
        img { max-width: 100%; display: block; }
        button { font-family: inherit; cursor: pointer; border: none; background: none; }

        /* ========== UTILITY ========== */
        .container {
            width: 100%;
            max-width: 1240px;
            margin: 0 auto;
            padding: 0 24px;
        }
        .section { padding: 80px 0; }
        .section-head {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            margin-bottom: 40px;
            gap: 20px;
        }
        .section-head h2 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(1.8rem, 3vw, 2.6rem);
            font-weight: 700;
            letter-spacing: -0.5px;
        }
        .section-head p { color: var(--muted); font-size: 0.95rem; }
        .link-more {
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--accent);
            display: inline-flex;
            align-items: center;
            gap: 6px;
            white-space: nowrap;
            transition: gap var(--transition);
        }
        .link-more:hover { gap: 10px; }

        /* ========== HEADER ========== */
        .header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(247, 244, 239, 0.85);
            backdrop-filter: blur(14px);
            border-bottom: 1px solid var(--border);
        }
        .nav {
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 72px;
            gap: 24px;
        }
        .logo {
            font-family: 'Playfair Display', serif;
            font-size: 1.5rem;
            font-weight: 700;
            letter-spacing: -0.5px;
        }
        .logo span { color: var(--accent); }
        .nav-links {
            display: flex;
            gap: 32px;
            list-style: none;
        }
        .nav-links a {
            font-size: 0.92rem;
            font-weight: 500;
            color: var(--primary-soft);
            position: relative;
            padding: 4px 0;
            transition: color var(--transition);
        }
        .nav-links a::after {
            content: '';
            position: absolute;
            left: 0; bottom: -2px;
            width: 0; height: 2px;
            background: var(--accent);
            transition: width var(--transition);
        }
        .nav-links a:hover { color: var(--accent); }
        .nav-links a:hover::after { width: 100%; }
        .nav-actions { display: flex; align-items: center; gap: 8px; }
        .icon-btn {
            width: 42px; height: 42px;
            display: grid;
            place-items: center;
            border-radius: 50%;
            color: var(--primary);
            font-size: 1.05rem;
            position: relative;
            transition: background var(--transition), color var(--transition);
        }
        .icon-btn:hover { background: var(--bg-soft); color: var(--accent); }
        .cart-badge {
            position: absolute;
            top: 4px; right: 4px;
            min-width: 18px; height: 18px;
            padding: 0 5px;
            background: var(--accent);
            color: #fff;
            font-size: 0.68rem;
            font-weight: 700;
            border-radius: 999px;
            display: grid;
            place-items: center;
            line-height: 1;
        }
        .menu-toggle { display: none; }

        /* ========== HERO ========== */
        .hero {
            padding: 72px 0 80px;
            position: relative;
            overflow: hidden;
        }
        .hero-grid {
            display: grid;
            grid-template-columns: 1.05fr 0.95fr;
            gap: 56px;
            align-items: center;
        }
        .eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 0.78rem;
            font-weight: 600;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            color: var(--accent);
            margin-bottom: 22px;
        }
        .eyebrow::before {
            content: '';
            width: 28px; height: 2px;
            background: var(--accent);
        }
        .hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(2.4rem, 5vw, 4rem);
            line-height: 1.08;
            font-weight: 700;
            letter-spacing: -1.5px;
            margin-bottom: 22px;
        }
        .hero h1 em {
            font-style: italic;
            color: var(--accent);
        }
        .hero p {
            color: var(--muted);
            font-size: 1.05rem;
            max-width: 480px;
            margin-bottom: 34px;
        }
        .hero-cta {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
            margin-bottom: 44px;
        }
        .btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 15px 30px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 0.95rem;
            transition: transform var(--transition), box-shadow var(--transition), background var(--transition), color var(--transition);
        }
        .btn-primary {
            background: var(--primary);
            color: #fff;
        }
        .btn-primary:hover {
            background: var(--accent);
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(200, 85, 61, 0.3);
        }
        .btn-ghost {
            background: transparent;
            color: var(--primary);
            border: 1.5px solid var(--border);
        }
        .btn-ghost:hover {
            border-color: var(--primary);
            transform: translateY(-2px);
        }
        .hero-stats {
            display: flex;
            gap: 40px;
            padding-top: 28px;
            border-top: 1px solid var(--border);
        }
        .stat strong {
            display: block;
            font-family: 'Playfair Display', serif;
            font-size: 1.7rem;
            font-weight: 700;
            line-height: 1.2;
        }
        .stat span {
            font-size: 0.82rem;
            color: var(--muted);
        }

        /* Hero visual */
        .hero-visual {
            position: relative;
            height: 500px;
        }
        .hero-img {
            position: absolute;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: var(--shadow);
            background: var(--bg-soft);
        }
        .hero-img img {
            width: 100%; height: 100%;
            object-fit: cover;
        }
        .hero-img.main {
            inset: 0 0 0 40px;
            height: 100%;
        }
        .hero-img.small {
            width: 190px; height: 190px;
            left: -18px;
            bottom: 42px;
            border: 6px solid var(--bg);
        }
        .hero-badge {
            position: absolute;
            top: 26px;
            right: -6px;
            background: var(--bg-card);
            border-radius: var(--radius);
            padding: 12px 18px;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: var(--shadow);
            font-size: 0.85rem;
            font-weight: 600;
        }
        .hero-badge i {
            color: var(--accent);
            font-size: 1.1rem;
        }
        .hero-badge small {
            display: block;
            font-weight: 400;
            color: var(--muted);
            font-size: 0.75rem;
        }

        /* ========== CATEGORIES ========== */
        .categories {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }
        .category {
            position: relative;
            border-radius: var(--radius);
            overflow: hidden;
            aspect-ratio: 4 / 5;
            cursor: pointer;
        }
        .category img {
            width: 100%; height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .category:hover img { transform: scale(1.07); }
        .category::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(31,27,22,0.75), transparent 55%);
        }
        .category-label {
            position: absolute;
            left: 20px; bottom: 18px;
            z-index: 2;
            color: #fff;
        }
        .category-label strong {
            display: block;
            font-family: 'Playfair Display', serif;
            font-size: 1.25rem;
            font-weight: 700;
        }
        .category-label span {
            font-size: 0.8rem;
            opacity: 0.85;
        }

        /* ========== PRODUCTS ========== */
        .products { background: var(--bg-soft); }
        .product-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 22px;
        }
        .product-card {
            background: var(--bg-card);
            border-radius: var(--radius);
            overflow: hidden;
            transition: transform var(--transition), box-shadow var(--transition);
            display: flex;
            flex-direction: column;
        }
        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: var(--shadow-hover);
        }
        .product-media {
            position: relative;
            aspect-ratio: 1 / 1;
            overflow: hidden;
            background: var(--bg);
        }
        .product-media img {
            width: 100%; height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        .product-card:hover .product-media img { transform: scale(1.06); }
        .product-tag {
            position: absolute;
            top: 12px; left: 12px;
            background: var(--primary);
            color: #fff;
            font-size: 0.7rem;
            font-weight: 700;
            letter-spacing: 0.6px;
            text-transform: uppercase;
            padding: 5px 10px;
            border-radius: 999px;
        }
        .product-tag.sale { background: var(--accent); }
        .wish-btn {
            position: absolute;
            top: 10px; right: 10px;
            width: 36px; height: 36px;
            border-radius: 50%;
            background: rgba(255,255,255,0.92);
            color: var(--primary);
            display: grid;
            place-items: center;
            font-size: 0.9rem;
            opacity: 0;
            transform: translateY(-6px);
            transition: all var(--transition);
        }
        .product-card:hover .wish-btn {
            opacity: 1;
            transform: translateY(0);
        }
        .wish-btn:hover { color: var(--accent); }
        .product-info {
            padding: 16px 18px 18px;
            display: flex;
            flex-direction: column;
            flex: 1;
        }
        .product-cat {
            font-size: 0.72rem;
            font-weight: 600;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 6px;
        }
        .product-name {
            font-size: 0.98rem;
            font-weight: 600;
            margin-bottom: 10px;
            line-height: 1.35;
        }
        .product-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
        }
        .price { font-weight: 700; font-size: 1.05rem; }
        .price del {
            font-weight: 400;
            font-size: 0.82rem;
            color: var(--muted);
            margin-left: 6px;
        }
        .add-btn {
            width: 38px; height: 38px;
            border-radius: 50%;
            background: var(--bg-soft);
            color: var(--primary);
            display: grid;
            place-items: center;
            font-size: 0.9rem;
            transition: all var(--transition);
        }
        .add-btn:hover {
            background: var(--accent);
            color: #fff;
            transform: scale(1.08);
        }
        .stars {
            color: #e0a63a;
            font-size: 0.75rem;
            margin-bottom: 10px;
            letter-spacing: 1px;
        }
        .stars span { color: var(--muted); margin-left: 6px; }

        /* ========== PROMO BANNER ========== */
        .promo {
            background: var(--primary);
            color: #fff;
            border-radius: 24px;
            padding: 56px;
            display: grid;
            grid-template-columns: 1fr auto;
            align-items: center;
            gap: 40px;
            position: relative;
            overflow: hidden;
        }
        .promo::before {
            content: '';
            position: absolute;
            right: -80px; top: -80px;
            width: 320px; height: 320px;
            background: radial-gradient(circle, rgba(200,85,61,0.5), transparent 70%);
        }
        .promo h2 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(1.7rem, 3vw, 2.5rem);
            font-weight: 700;
            margin-bottom: 12px;
            position: relative;
        }
        .promo p {
            color: rgba(255,255,255,0.7);
            max-width: 460px;
            position: relative;
        }
        .promo .btn-primary {
            background: var(--accent);
            position: relative;
            white-space: nowrap;
        }
        .promo .btn-primary:hover {
            background: #fff;
            color: var(--primary);
        }

        /* ========== NEWSLETTER ========== */
        .newsletter {
            text-align: center;
            padding: 72px 0;
        }
        .newsletter h2 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(1.7rem, 3vw, 2.4rem);
            margin-bottom: 12px;
        }
        .newsletter p {
            color: var(--muted);
            max-width: 440px;
            margin: 0 auto 28px;
        }
        .newsletter-form {
            display: flex;
            max-width: 480px;
            margin: 0 auto;
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 999px;
            padding: 6px;
            box-shadow: var(--shadow);
        }
        .newsletter-form input {
            flex: 1;
            border: none;
            background: transparent;
            padding: 12px 20px;
            font-family: inherit;
            font-size: 0.92rem;
            color: var(--primary);
            outline: none;
        }
        .newsletter-form input::placeholder { color: var(--muted); }
        .newsletter-form button {
            padding: 12px 26px;
            border-radius: 999px;
            background: var(--primary);
            color: #fff;
            font-weight: 600;
            font-size: 0.9rem;
            transition: background var(--transition);
        }
        .newsletter-form button:hover { background: var(--accent); }

        /* ========== FOOTER ========== */
        .footer {
            background: var(--bg-card);
            border-top: 1px solid var(--border);
            padding: 60px 0 28px;
        }
        .footer-grid {
            display: grid;
            grid-template-columns: 1.5fr 1fr 1fr 1fr;
            gap: 40px;
            margin-bottom: 48px;
        }
        .footer-brand p {
            color: var(--muted);
            font-size: 0.9rem;
            max-width: 280px;
            margin: 16px 0 20px;
        }
        .socials { display: flex; gap: 10px; }
        .socials a {
            width: 38px; height: 38px;
            border-radius: 50%;
            background: var(--bg-soft);
            display: grid;
            place-items: center;
            color: var(--primary);
            font-size: 0.9rem;
            transition: all var(--transition);
        }
        .socials a:hover {
            background: var(--accent);
            color: #fff;
            transform: translateY(-3px);
        }
        .footer-col h4 {
            font-size: 0.82rem;
            font-weight: 700;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            margin-bottom: 18px;
        }
        .footer-col ul { list-style: none; display: grid; gap: 12px; }
        .footer-col a {
            font-size: 0.9rem;
            color: var(--muted);
            transition: color var(--transition);
        }
        .footer-col a:hover { color: var(--accent); }
        .footer-bottom {
            border-top: 1px solid var(--border);
            padding-top: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            font-size: 0.82rem;
            color: var(--muted);
        }

        /* ========== RESPONSIVE ========== */
        @media (max-width: 1024px) {
            .hero-grid { grid-template-columns: 1fr; gap: 40px; }
            .hero-visual { height: 380px; }
            .categories { grid-template-columns: repeat(2, 1fr); }
            .product-grid { grid-template-columns: repeat(3, 1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 768px) {
            .nav-links { display: none; }
            .menu-toggle { display: grid; }
            .section { padding: 56px 0; }
            .product-grid { grid-template-columns: repeat(2, 1fr); gap: 14px; }
            .promo {
                grid-template-columns: 1fr;
                padding: 36px 28px;
                text-align: center;
            }
            .promo p { margin: 0 auto; }
            .hero-stats { gap: 24px; }
            .hero-img.small { width: 130px; height: 130px; left: 0; }
            .hero-badge { right: 0; }
        }
        @media (max-width: 480px) {
            .categories { grid-template-columns: 1fr; }
            .product-grid { grid-template-columns: 1fr; }
            .footer-grid { grid-template-columns: 1fr; }
            .newsletter-form { flex-direction: column; border-radius: 16px; }
            .newsletter-form button { width: 100%; }
            .hero-stats { flex-wrap: wrap; gap: 18px; }
        }
    </style>
</head>
<body>

    <!-- ========== HEADER ========== -->
    <header class="header">
        <div class="container nav">
            <a href="#" class="logo">Nexus<span>Shop</span></a>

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
                <span class="eyebrow">New Season · 2026</span>
                <h1>Curated goods for the <em>modern</em> home.</h1>
                <p>Thoughtfully sourced essentials — from handcrafted furniture to everyday carry. Free shipping on orders over $80.</p>

                <div class="hero-cta">
                    <a href="#products" class="btn btn-primary">
                        Shop Collection <i class="fa-solid fa-arrow-right"></i>
                    </a>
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
                    <div>
                        Free Shipping
                        <small>On orders over $80</small>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ========== CATEGORIES ========== -->
    <section class="section" id="categories">
        <div class="container">
            <div class="section-head">
                <div>
                    <h2>Shop by Category</h2>
                    <p>Find exactly what you need, faster.</p>
                </div>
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
                <div>
                    <h2>Featured Products</h2>
                    <p>Handpicked favourites from our latest drop.</p>
                </div>
                <a href="#" class="link-more">See all products <i class="fa-solid fa-arrow-right"></i></a>
            </div>

            <div class="product-grid">
                <!-- Product 1 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1503602642458-232111445657?w=600&q=80" alt="Wooden chair">
                        <span class="product-tag">New</span>
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Furniture</span>
                        <h3 class="product-name">Oak Lounge Chair</h3>
                        <div class="stars">★★★★★ <span>(48)</span></div>
                        <div class="product-footer">
                            <span class="price">$249</span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 2 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=600&q=80" alt="Pendant lamp">
                        <span class="product-tag sale">-20%</span>
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Lighting</span>
                        <h3 class="product-name">Brass Pendant Lamp</h3>
                        <div class="stars">★★★★☆ <span>(31)</span></div>
                        <div class="product-footer">
                            <span class="price">$96 <del>$120</del></span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 3 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1578500494198-246f612d3b3d?w=600&q=80" alt="Ceramic vase">
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Decor</span>
                        <h3 class="product-name">Matte Ceramic Vase</h3>
                        <div class="stars">★★★★★ <span>(76)</span></div>
                        <div class="product-footer">
                            <span class="price">$42</span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 4 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1544816155-12df9643f363?w=600&q=80" alt="Leather bag">
                        <span class="product-tag">New</span>
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Accessories</span>
                        <h3 class="product-name">Leather Weekender Bag</h3>
                        <div class="stars">★★★★☆ <span>(22)</span></div>
                        <div class="product-footer">
                            <span class="price">$189</span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 5 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=600&q=80" alt="Table lamp">
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Lighting</span>
                        <h3 class="product-name">Arched Table Lamp</h3>
                        <div class="stars">★★★★★ <span>(54)</span></div>
                        <div class="product-footer">
                            <span class="price">$78</span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 6 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1592078615290-033ee584e267?w=600&q=80" alt="Side table">
                        <span class="product-tag sale">-15%</span>
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Furniture</span>
                        <h3 class="product-name">Minimal Side Table</h3>
                        <div class="stars">★★★★☆ <span>(19)</span></div>
                        <div class="product-footer">
                            <span class="price">$134 <del>$158</del></span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 7 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1602874801006-e26c4c5b5b8a?w=600&q=80" alt="Candle">
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Decor</span>
                        <h3 class="product-name">Soy Wax Candle Set</h3>
                        <div class="stars">★★★★★ <span>(83)</span></div>
                        <div class="product-footer">
                            <span class="price">$28</span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>

                <!-- Product 8 -->
                <article class="product-card">
                    <div class="product-media">
                        <img src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80" alt="Watch">
                        <button class="wish-btn" aria-label="Add to wishlist"><i class="fa-regular fa-heart"></i></button>
                    </div>
                    <div class="product-info">
                        <span class="product-cat">Accessories</span>
                        <h3 class="product-name">Minimal Wrist Watch</h3>
                        <div class="stars">★★★★☆ <span>(37)</span></div>
                        <div class="product-footer">
                            <span class="price">$215</span>
                            <button class="add-btn" aria-label="Add to cart"><i class="fa-solid fa-plus"></i></button>
                        </div>
                    </div>
                </article>
            </div>
        </div>
    </section>

    <!-- ========== PROMO ========== -->
    <section class="section"
