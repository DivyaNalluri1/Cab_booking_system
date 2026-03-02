<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>Login | QuickRide</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --primary: #FF7A00;
            --text-dark: #1D1D1F;
            --text-sub: #86868B;
            --glass: rgba(255, 255, 255, 0.5);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body { 
            height: 100%; 
            width: 100%; 
            overflow: hidden; 
            font-family: 'Inter', sans-serif;
            background: #F5F5F7;
        }

        body {
            display: flex;
            flex-direction: column;
            background-image: 
                radial-gradient(at 0% 0%, rgba(255,122,0,0.1) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(255,122,0,0.05) 0px, transparent 50%);
        }

        /* --- Nav Bar --- */
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 8%; /* Reduced padding */
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            z-index: 10;
        }

        .logo { font-size: 1.3rem; font-weight: 800; color: var(--text-dark); text-decoration: none; }
        .logo span { color: var(--primary); }

        /* --- Centered Wrapper --- */
        .auth-wrapper {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 10px;
        }

        /* --- COMPACT GLASS CARD --- */
        .glass-card {
            background: var(--glass);
            backdrop-filter: blur(30px);
            -webkit-backdrop-filter: blur(30px);
            border: 1px solid rgba(255, 255, 255, 0.6);
            border-radius: 32px; /* Slightly tighter radius */
            padding: 30px 40px; /* Reduced vertical padding from 50px */
            width: 100%;
            max-width: 440px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.03);
            text-align: center;
        }

        .glass-card h2 {
            font-size: 1.8rem; /* Reduced font size */
            font-weight: 800;
            letter-spacing: -1px;
            margin-bottom: 5px;
            color: var(--text-dark);
        }

        .subtitle {
            color: var(--text-sub);
            margin-bottom: 25px; /* Reduced margin */
            font-size: 0.9rem;
        }

        /* Form Layout */
        .form-group { margin-bottom: 12px; } /* Reduced spacing between inputs */

        input, select {
            width: 100%;
            padding: 14px 18px; /* Slightly slimmer padding */
            background: rgba(255, 255, 255, 0.7);
            border: 1px solid rgba(0, 0, 0, 0.05);
            border-radius: 16px;
            font-size: 0.95rem;
            outline: none;
            transition: 0.3s ease;
        }

        input:focus { background: white; border-color: var(--primary); }

        .btn-submit {
            width: 100%;
            padding: 15px;
            background: var(--text-dark);
            color: white;
            border: none;
            border-radius: 16px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 8px;
            transition: 0.3s;
        }

        .btn-submit:hover { background: var(--primary); transform: translateY(-2px); }

        .footer-link {
            margin-top: 20px;
            font-size: 0.85rem;
            color: var(--text-sub);
        }

        .footer-link a { color: var(--text-dark); font-weight: 700; text-decoration: none; }
    </style>
</head>
<body>

    <nav>
        <a href="index" class="logo">Quick<span>Ride</span></a>
        <a href="register" style="padding: 8px 20px; border-radius: 15px; background: var(--primary); color: white; text-decoration: none; font-size: 0.8rem; font-weight: 600;">Join Now</a>
    </nav>

    <div class="auth-wrapper">
        <div class="glass-card">
            <h2>Sign in.</h2>
            <p class="subtitle">Enter your details below.</p>

            <form id="loginForm">
                <div class="form-group"><input type="email" id="email" placeholder="Email" required></div>
                <div class="form-group"><input type="password" id="password" placeholder="Password" required></div>
                <div class="form-group">
                    <select id="role">
                        <option value="user">Rider</option>
                        <option value="driver">Driver</option>
                    </select>
                </div>
                <button type="submit" class="btn-submit"><a href="user-dashboard"></a>Continue</button>
            </form>

            <div class="footer-link">
                New user? <a href="register" >Create account</a>
            </div>
        </div>
    </div>

</body>
</html>