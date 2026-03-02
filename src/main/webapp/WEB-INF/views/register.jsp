<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | QuickRide</title>
    <link rel="stylesheet" href="../css/style.css">
    <script src="../js/app.js"></script>
    <style>
        body { display: flex; flex-direction: column; min-height: 100vh; background-color: #f4f4f4; }
        .auth-wrapper { flex: 1; display: flex; justify-content: center; align-items: center; padding: 20px; }
        
        .reg-card {
            background: #ffffff;
            padding: 25px 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 650px;
            border-top: 6px solid #ff9800;
        }

        .form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .full-width { grid-column: span 2; }
        
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; color: #333; }
        .form-group input, .form-group select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 6px; font-size: 0.95rem; }

        /* Driver section styling aligned with Drivers & Vehicles Tables */
        #driverExtra { 
            display: none; 
            grid-column: span 2;
            background: #fffcf5;
            padding: 20px;
            border-radius: 8px;
            border: 1px dashed #ff9800;
            margin-top: 10px;
        }
        .driver-title { grid-column: span 2; color: #ff9800; font-weight: bold; margin-bottom: 10px; border-bottom: 1px solid #ffe0b2; }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="index.html" class="logo">QuickRide 🚕</a>
        <ul class="nav-links">
            <li><a href="index">Home</a></li>
            <li><a href="index#about">About</a></li>
            <li><a href="index#contact">Contact</a></li>
            <li><a href="login">Login</a></li>
            <li><a href="register" class="btn btn-primary">Register</a></li>
        </ul>
    </nav>

    <div class="auth-wrapper">
        <div class="reg-card">
            <h2 style="text-align: center; margin-bottom: 20px; color: #1a1a1a;">Create Account</h2>
            
            <form id="registerForm">
                <div class="form-grid">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" placeholder="John Doe" required>
                    </div>
                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" placeholder="john@example.com" required>
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <input type="tel" name="phone" placeholder="+1234567890" required>
                    </div>
                    <div class="form-group">
                        <label>Password</label>
                        <input type="password" name="password" placeholder="••••••••" required>
                    </div>
                    
                    <div class="form-group full-width">
                        <label>Register As (Role)</label>
                        <select id="roleSelect" name="role" onchange="toggleDriverFields()">
                            <option value="RIDER">Rider</option>
                            <option value="DRIVER">Driver</option>
                        </select>
                    </div>

                    <div id="driverExtra" class="form-grid">
                        <div class="driver-title">Driver & Vehicle Information</div>
                        <div class="form-group">
                            <label>License Number</label>
                            <input type="text" name="license_number" placeholder="Enter DL Number">
                        </div>
                        <div class="form-group">
                            <label>Plate Number</label>
                            <input type="text" name="plate_number" placeholder="ABC-1234">
                        </div>
                        <div class="form-group">
                            <label>Vehicle Type</label>
                            <select name="vehicle_type">
                                <option value="MINI">MINI</option>
                                <option value="SEDAN">SEDAN</option>
                                <option value="SUV">SUV</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Vehicle Model</label>
                            <input type="text" name="model" placeholder="e.g. Toyota Camry">
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 25px; padding: 14px; font-size: 1.1rem;">Sign Up</button>
            </form>

            <div style="text-align: center; margin-top: 15px;">
                Already have an account? <a href="login" style="color: #ff9800; text-decoration: none; font-weight: bold;">Login</a>
            </div>
        </div>
    </div>

</body>
</html>