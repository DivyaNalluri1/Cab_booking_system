<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>QuickRide | Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #FF7A00;
            --primary-light: rgba(255, 122, 0, 0.1);
            --dark: #1D1D1F;
            --sub-text: #86868B;
            --glass: rgba(255, 255, 255, 0.6);
            --sidebar-bg: rgba(255, 255, 255, 0.4);
        }

        /* Essential Global Setup */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body { 
            height: 100vh; width: 100vw; 
            font-family: 'Inter', sans-serif; 
            background-color: #F5F5F7;
            color: var(--dark);
            overflow: hidden; /* Modern dashboards usually don't scroll the whole body */
        }

        body {
            display: flex;
            background-image: 
                radial-gradient(at 0% 0%, rgba(255,122,0,0.08) 0px, transparent 40%),
                radial-gradient(at 100% 100%, rgba(255,122,0,0.05) 0px, transparent 40%);
        }

        /* --- Sidebar Navigation --- */
        .sidebar {
            width: 260px;
            background: var(--sidebar-bg);
            backdrop-filter: blur(30px);
            -webkit-backdrop-filter: blur(30px);
            border-right: 1px solid rgba(0,0,0,0.05);
            display: flex;
            flex-direction: column;
            padding: 40px 20px;
            z-index: 100;
        }

        .logo {
            font-size: 1.5rem; font-weight: 800; color: var(--dark);
            text-decoration: none; margin-bottom: 50px; text-align: center;
        }
        .logo span { color: var(--primary); }

        .nav-menu { list-style: none; flex: 1; }
        .nav-item { margin-bottom: 10px; }
        
        .nav-link {
            text-decoration: none; color: var(--sub-text);
            padding: 14px 20px; display: flex; align-items: center;
            border-radius: 18px; font-weight: 600; font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .nav-item.active .nav-link, .nav-link:hover {
            background: white; color: var(--primary);
            box-shadow: 0 10px 20px rgba(0,0,0,0.04);
        }

        .logout-btn {
            color: #FF3B30; text-decoration: none; font-weight: 700;
            font-size: 0.9rem; padding: 14px 20px;
        }

        /* --- Main Layout --- */
        .main-content {
            flex: 1;
            padding: 40px 5%;
            overflow-y: auto;
        }

        .top-bar {
            display: flex; justify-content: space-between; align-items: flex-end;
            margin-bottom: 35px;
        }

        .top-bar h1 { font-size: 2.2rem; font-weight: 800; letter-spacing: -1.5px; }
        .status-badge {
            background: var(--primary-light); color: var(--primary);
            padding: 6px 14px; border-radius: 12px; font-weight: 700; font-size: 0.8rem;
        }

        /* --- High-End Hero Card --- */
        .hero-card {
            background: var(--glass);
            backdrop-filter: blur(25px);
            -webkit-backdrop-filter: blur(25px);
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 40px;
            padding: 45px;
            display: flex; align-items: center; justify-content: space-between;
            box-shadow: 0 30px 60px rgba(0,0,0,0.03);
            margin-bottom: 30px;
            transition: 0.4s ease;
        }

        .hero-text { flex: 1; padding-right: 40px; }
        .hero-text h2 { font-size: 2.6rem; font-weight: 800; line-height: 1.1; margin-bottom: 15px; }
        .hero-text p { color: var(--sub-text); font-size: 1.1rem; margin-bottom: 30px; }

        .quick-options { display: flex; gap: 15px; margin-bottom: 30px; }
        .pill {
            background: white; padding: 10px 20px; border-radius: 14px;
            font-weight: 600; font-size: 0.85rem; border: 1px solid rgba(0,0,0,0.05);
            cursor: pointer; transition: 0.3s;
        }
        .pill:hover { border-color: var(--primary); color: var(--primary); transform: translateY(-2px); }

        .hero-image img {
            width: 400px; border-radius: 30px;
            box-shadow: 20px 20px 50px rgba(0,0,0,0.1);
            transition: 0.6s cubic-bezier(0.23, 1, 0.32, 1);
        }

        .hero-card:hover .hero-image img { transform: scale(1.03) rotate(-1deg); }

        .btn-primary {
            display: inline-block; background: var(--dark); color: white;
            padding: 16px 35px; border-radius: 18px; text-decoration: none;
            font-weight: 700; transition: 0.3s;
        }
        .btn-primary:hover { background: var(--primary); transform: translateY(-3px); box-shadow: 0 10px 20px rgba(255,122,0,0.2); }

        /* --- Secondary Stats Card --- */
        .bottom-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 25px;
        }

        .info-card {
            background: var(--glass); backdrop-filter: blur(20px);
            padding: 30px; border-radius: 30px; border: 1px solid rgba(255, 255, 255, 0.7);
        }

        .info-card h3 { font-size: 0.8rem; text-transform: uppercase; letter-spacing: 1px; color: var(--sub-text); margin-bottom: 15px; }
        .info-card .val { font-size: 1.8rem; font-weight: 800; }

    </style>
</head>
<body>

    <aside class="sidebar">
        <a href="index" class="logo">Quick<span>Ride</span></a>
        <ul class="nav-menu">
            <li class="nav-item active"><a href="#" class="nav-link">🏠 Dashboard</a></li>
            <li class="nav-item"><a href="#" class="nav-link">📍 Book Ride</a></li>
            <li class="nav-item"><a href="#" class="nav-link">🕒 Trip History</a></li>
            <li class="nav-item"><a href="#" class="nav-link">💳 Wallet</a></li>
            <li class="nav-item"><a href="#" class="nav-link">👤 Profile</a></li>
        </ul>
        <a href="login" class="logout-btn">🚪 Logout</a>
    </aside>

    <main class="main-content">
        <header class="top-bar">
            <div>
                <p style="color: var(--sub-text); font-weight: 600;">Welcome back,</p>
                <h1 id="user-greeting">Rider</h1>
            </div>
            <div style="text-align: right;">
                <p style="font-weight: 700; margin-bottom: 5px;">Feb 25, 2026</p>
                <span class="status-badge">System: Active</span>
            </div>
        </header>

        <section class="hero-card">
            <div class="hero-text">
                <h2>Arrive in<br>Absolute Style.</h2>
                <p>Select a quick destination or book a custom trip.</p>
                
                <div class="quick-options">
                    <div class="pill">🏠 Home</div>
                    <div class="pill">💼 Work</div>
                    <div class="pill">✨ Airport</div>
                </div>

                <a href="#" class="btn-primary">Book New Ride</a>
            </div>
            
            <div class="hero-image">
                <img src="https://i.pinimg.com/736x/6f/c0/3c/6fc03c0abfa83529aeb20afe47f1f809.jpg" alt="Luxury Car">
            </div>
        </section>

        <div class="bottom-grid">
            <div class="info-card">
                <h3>Current Ride</h3>
                <div class="val" style="color: var(--primary);">No Active Trip</div>
                <p style="color: var(--sub-text); font-size: 0.85rem; margin-top: 10px;">Your driver will appear here.</p>
            </div>
            
            <div class="info-card">
                <h3>Quick Guide</h3>
                <p style="color: var(--sub-text); line-height: 1.6; font-size: 0.9rem;">
                    Manage your trips and payments easily. For help, contact support 24/7.
                </p>
            </div>
        </div>
    </main>

    <script>
        // Simple Dynamic Logic for Name
        document.addEventListener('DOMContentLoaded', () => {
            // This is where you connect back-end data
            const userName = "Rider"; 
            document.getElementById('user-greeting').innerText = userName;
        });
    </script>

</body>
</html>