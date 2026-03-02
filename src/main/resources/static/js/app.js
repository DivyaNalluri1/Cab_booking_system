const API_BASE_URL = "/api/auth";

document.addEventListener("DOMContentLoaded", () => {
    console.log("✅ App.js is connected to login.html");

    // --- 1. UI LOGIC ---
    const roleSelect = document.getElementById('roleSelect');
    const extraFields = document.getElementById('driverExtra');
    if (roleSelect && extraFields) {
        roleSelect.addEventListener("change", () => {
            extraFields.style.display = (roleSelect.value === 'DRIVER') ? 'grid' : 'none';
        });
    }

    // --- 2. REGISTRATION LOGIC ---
    const registerForm = document.getElementById("registerForm");
    if (registerForm) {
        registerForm.addEventListener("submit", async (e) => {
            e.preventDefault();
            const formData = new FormData(registerForm);
            const rawData = Object.fromEntries(formData.entries());
            const userPayload = {
                fullName: rawData.name,
                email: rawData.email,
                phone: rawData.phone,
                password: rawData.password,
                role: rawData.role,
                licenseNumber: rawData.license_number || null,
                plateNumber: rawData.plate_number || null,
                vehicleType: rawData.vehicle_type || null,
                model: rawData.model || null
            };

            try {
                const response = await fetch(`${API_BASE_URL}/register`, {
                    method: "POST",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify(userPayload)
                });
                if (response.ok) {
                    alert("Registration Successful!");
                    window.location.href = "login.html";
                } else {
                    const errorMsg = await response.text();
                    alert("Error: " + errorMsg);
                }
            } catch (err) { console.error(err); }
        });
    }

    // --- 3. LOGIN LOGIC (THE FIX) ---
    const loginForm = document.getElementById("loginForm");
    if (loginForm) {
        loginForm.addEventListener("submit", async (e) => {
            e.preventDefault();
            console.log("🚀 Form Submit Triggered");

            const email = document.getElementById("email").value;
            const password = document.getElementById("password").value;

            try {
                const response = await fetch(`${API_BASE_URL}/login`, {
                    method: "POST",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify({ email, password })
                });

                console.log("📡 Response Status:", response.status);

                if (response.ok) {
                    const user = await response.json();
                    console.log("👤 User Data Received:", user);

                    // Store details
                    localStorage.setItem('userName', user.fullName);
                    localStorage.setItem('userRole', user.role);

                    // FORCE REDIRECT - Using absolute paths if needed
                    if (user.role === 'DRIVER') {
                        console.log("Moving to Driver Dashboard...");
                        window.location.assign("driver-dashboard.html");
                    } else {
                        console.log("Moving to User Dashboard...");
                        window.location.assign("user-dashboard.html");
                    }
                } else {
                    const errorText = await response.text();
                    alert("Login Failed: " + errorText);
                }
            } catch (error) {
                console.error("❌ Connection Error:", error);
                alert("Cannot reach the server. Make sure Spring Boot is running on port 8081.");
            }
        });
    }
});