<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Color Hunt - Sign Up</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow-x: hidden;
            padding: 20px 0;
        }

        .bg-circles {
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            pointer-events: none;
            z-index: 0;
        }

        .circle {
            position: absolute;
            border-radius: 50%;
            opacity: 0.12;
            animation: float 6s ease-in-out infinite;
        }

        .circle:nth-child(1) { width: 80px; height: 80px; background: #ff6b6b; top: 5%; left: 5%; animation-delay: 0s; }
        .circle:nth-child(2) { width: 100px; height: 100px; background: #4ecdc4; top: 15%; right: 10%; animation-delay: 1s; }
        .circle:nth-child(3) { width: 60px; height: 60px; background: #ffe66d; bottom: 15%; left: 8%; animation-delay: 2s; }
        .circle:nth-child(4) { width: 90px; height: 90px; background: #a29bfe; bottom: 25%; right: 8%; animation-delay: 0.5s; }
        .circle:nth-child(5) { width: 70px; height: 70px; background: #fd79a8; top: 50%; right: 5%; animation-delay: 1.5s; }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        .container {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 440px;
            padding: 20px;
        }

        .logo {
            text-align: center;
            margin-bottom: 25px;
        }

        .logo h1 {
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(90deg, #ff6b6b, #ffe66d, #4ecdc4, #a29bfe);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 2px;
        }

        .logo p {
            color: rgba(255,255,255,0.5);
            margin-top: 5px;
            font-size: 0.85rem;
        }

        .card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 35px 40px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4);
        }

        .card h2 {
            color: white;
            font-size: 1.4rem;
            margin-bottom: 22px;
            text-align: center;
            font-weight: 600;
        }

        .alert {
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 18px;
            font-size: 0.875rem;
        }

        .alert-error {
            background: rgba(255, 107, 107, 0.2);
            border: 1px solid rgba(255, 107, 107, 0.5);
            color: #ff6b6b;
        }

        .form-group {
            margin-bottom: 17px;
        }

        .form-group label {
            display: block;
            color: rgba(255,255,255,0.7);
            font-size: 0.85rem;
            margin-bottom: 7px;
            font-weight: 500;
        }

        .form-group input {
            width: 100%;
            padding: 11px 15px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 10px;
            color: white;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            outline: none;
        }

        .form-group input:focus {
            border-color: #a29bfe;
            background: rgba(255, 255, 255, 0.12);
            box-shadow: 0 0 0 3px rgba(162, 155, 254, 0.15);
        }

        .form-group input::placeholder {
            color: rgba(255,255,255,0.3);
        }

        .hint {
            font-size: 0.75rem;
            color: rgba(255,255,255,0.35);
            margin-top: 5px;
        }

        .btn-primary {
            width: 100%;
            padding: 13px;
            background: linear-gradient(135deg, #6c5ce7, #a29bfe);
            border: none;
            border-radius: 10px;
            color: white;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 8px;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(108, 92, 231, 0.4);
        }

        .divider {
            text-align: center;
            color: rgba(255,255,255,0.3);
            margin: 18px 0;
            font-size: 0.875rem;
        }

        .link-btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: transparent;
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            color: rgba(255,255,255,0.7);
            font-size: 0.9rem;
            text-align: center;
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .link-btn:hover {
            background: rgba(255, 255, 255, 0.08);
            color: white;
        }

        .strength-bar {
            height: 4px;
            border-radius: 2px;
            background: rgba(255,255,255,0.1);
            margin-top: 8px;
            overflow: hidden;
        }

        .strength-fill {
            height: 100%;
            width: 0%;
            border-radius: 2px;
            transition: all 0.3s ease;
        }
    </style>
</head>
<body>
    <div class="bg-circles">
        <div class="circle"></div>
        <div class="circle"></div>
        <div class="circle"></div>
        <div class="circle"></div>
        <div class="circle"></div>
    </div>

    <div class="container">
        <div class="logo">
            <h1>🎨 COLOR HUNT</h1>
            <p>Join the challenge!</p>
        </div>

        <div class="card">
            <h2>Create Account</h2>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">⚠ <%= request.getAttribute("error") %></div>
            <% } %>

            <form action="<%= request.getContextPath() %>/signup" method="post" id="signupForm">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" placeholder="Choose a username" minlength="3" maxlength="20" required
                           value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
                    <div class="hint">3-20 characters</div>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Your email address" required
                           value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Create a password" minlength="6" required oninput="checkStrength(this.value)">
                    <div class="strength-bar"><div class="strength-fill" id="strengthFill"></div></div>
                    <div class="hint" id="strengthText">At least 6 characters</div>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Repeat your password" required>
                </div>

                <button type="submit" class="btn-primary">🚀 Create Account</button>
            </form>

            <div class="divider">— already have an account? —</div>
            <a href="<%= request.getContextPath() %>/login" class="link-btn">🔑 Login</a>
        </div>
    </div>

    <script>
        function checkStrength(val) {
            const fill = document.getElementById('strengthFill');
            const text = document.getElementById('strengthText');
            if (val.length < 6) {
                fill.style.width = '25%';
                fill.style.background = '#ff6b6b';
                text.textContent = 'Too short';
            } else if (val.length < 10) {
                fill.style.width = '60%';
                fill.style.background = '#ffe66d';
                text.textContent = 'Fair';
            } else {
                fill.style.width = '100%';
                fill.style.background = '#4ecdc4';
                text.textContent = 'Strong!';
            }
        }

        document.getElementById('signupForm').addEventListener('submit', function(e) {
            const pass = document.getElementById('password').value;
            const confirm = document.getElementById('confirmPassword').value;
            if (pass !== confirm) {
                e.preventDefault();
                alert('Passwords do not match!');
            }
        });
    </script>
</body>
</html>
