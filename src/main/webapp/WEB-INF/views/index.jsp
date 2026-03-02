<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>QuickRide | The New Standard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;500;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #FF7A00;
            --primary-light: #FFF4EB;
            --text-main: #1D1D1F;
            --text-sub: #86868B;
            --bg-body: #F5F5F7;
            --card-shadow: 0 20px 40px rgba(0,0,0,0.04);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background-color: var(--bg-body);
            color: var(--text-main);
            line-height: 1.5;
        }

        /* Modern Glass Navbar */
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 8%;
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(0,0,0,0.05);
        }

        .logo {
            font-size: 1.4rem;
            font-weight: 800;
            color: var(--text-main);
            text-decoration: none;
            letter-spacing: -0.5px;
        }

        .logo span { color: var(--primary); }

        .nav-links {
            display: flex;
            gap: 35px;
            list-style: none;
        }

        .nav-links a {
            color: var(--text-sub);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            transition: 0.2s;
        }

        .nav-links a:hover { color: var(--primary); }

        /* Minimalist Hero */
        .hero {
            padding: 120px 8% 180px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: radial-gradient(circle at 80% 20%, #fff4eb 0%, #f5f5f7 100%);
        }

        .hero-text { max-width: 600px; }

        .hero-text h1 {
            font-size: 4.5rem;
            font-weight: 800;
            line-height: 1.1;
            margin-bottom: 25px;
            letter-spacing: -2px;
        }

        .hero-text p {
            font-size: 1.4rem;
            color: var(--text-sub);
            margin-bottom: 40px;
            font-weight: 400;
        }

        .btn {
            padding: 16px 35px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            display: inline-block;
        }

        .btn-orange {
            background: var(--primary);
            color: white;
            box-shadow: 0 10px 25px rgba(255, 122, 0, 0.25);
        }

        .btn-orange:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(255, 122, 0, 0.35);
        }

        /* Floating Info Cards */
        .features {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
            padding: 0 8%;
            margin-top: -80px;
        }

        .f-card {
            background: white;
            padding: 40px;
            border-radius: 24px;
            box-shadow: var(--card-shadow);
            border: 1px solid rgba(0,0,0,0.02);
            transition: 0.4s;
        }

        .f-card:hover {
            transform: translateY(-10px);
            border-color: var(--primary-light);
        }

        .f-card .icon-box {
            width: 50px;
            height: 50px;
            background: var(--primary-light);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 25px;
            font-size: 1.5rem;
        }

        .f-card h3 {
            font-size: 1.3rem;
            margin-bottom: 12px;
            font-weight: 700;
        }

        .f-card p {
            color: var(--text-sub);
            font-size: 1rem;
            line-height: 1.6;
        }

        footer {
            padding: 80px 8% 40px;
            text-align: center;
            color: var(--text-sub);
            font-size: 0.9rem;
        }

        /* Decorative circle */
        .circle-decor {
            position: absolute;
            right: 5%;
            top: 15%;
            width: 400px;
            height: 400px;
            background: var(--primary);
            filter: blur(150px);
            opacity: 0.1;
            z-index: 0;
            pointer-events: none;
        }
    </style>
</head>
<body>

    <div class="circle-decor"></div>

    <nav>
        <a href="#" class="logo">Quick<span>Ride</span></a>
        <ul class="nav-links">
            <li><a href="#">The Fleet</a></li>
            <li><a href="#">Safety</a></li>
            <li><a href="#">Pricing</a></li>
            <li><a href="login" style="color: var(--text-main); font-weight: 700;">Login</a></li>
        </ul>
        <a href="#" class="btn btn-orange" style="padding: 10px 25px; font-size: 0.9rem;">Get Started</a>
    </nav>

    <section class="hero">
        <div class="hero-text">
            <h1>Arrive in<br>Absolute Style.</h1>
            <p>The city's most reliable premium ride-sharing experience. Dynamic, safe, and always on time.</p>
            <a href="#" class="btn btn-orange">Book Your Journey</a>
        </div>
        <div class="hero-image">
            <img src="https://i.pinimg.com/1200x/88/fd/ec/88fdec28e166d79bd5bfd7b7d319c888.jpg" 
                 alt="Luxury Ride" 
                 style="width: 500px; border-radius: 30px; box-shadow: 20px 20px 60px rgba(0,0,0,0.1);">
        </div>
    </section>

    <section class="features">
        <div class="f-card">
            <div class="icon-box">⚡</div>
            <h3>Smart Dispatch</h3>
            <p>Our algorithms predict traffic patterns to ensure your driver is always 2 minutes away.</p>
        </div>
        <div class="f-card">
            <div class="icon-box">🛡️</div>
            <h3>Air-Tight Safety</h3>
            <p>Every trip is insured and monitored by our 24/7 dedicated security response team.</p>
        </div>
        <div class="f-card">
            <div class="icon-box">✨</div>
            <h3>Zero Surge</h3>
            <p>We believe in fair pricing. No hidden fees or unexpected surge charges, ever.</p>
        </div>
    </section>

    <footer>
        <p>&copy; 2026 QuickRide Systems. Designed for the modern urbanite.</p>
    </footer>

</body>
</html>