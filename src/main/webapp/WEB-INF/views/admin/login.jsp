
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String ctx = request.getContextPath();
    String errorMessage = (String) request.getAttribute("errorMessage");
    String enteredEmail = (String) request.getAttribute("enteredEmail");

    if (enteredEmail == null) enteredEmail = "";

    String safeEmail = enteredEmail.replace("&", "&amp;")
        .replace("<", "&lt;").replace(">", "&gt;")
        .replace("\"", "&quot;").replace("'", "&#39;");

    String safeError = errorMessage == null ? "" :
        errorMessage.replace("&", "&amp;")
        .replace("<", "&lt;").replace(">", "&gt;")
        .replace("\"", "&quot;").replace("'", "&#39;");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login | QuickBite.</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Poppins:wght@500;600;700;800&display=swap" rel="stylesheet">

<style>
:root {
    --orange: #F07836;
    --green: #244C3A;
    --dark: #292824;
    --gold: #E8B95D;
    --muted: #77736b;
    --border: #e9dfd0;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 25px;
    position: relative;
    overflow: hidden;
    font-family: 'DM Sans', sans-serif;

    /* Dark premium restaurant background */
    background:
        radial-gradient(ellipse at 15% 20%, rgba(240,120,54,.25), transparent 35%),
        radial-gradient(ellipse at 85% 80%, rgba(232,185,93,.15), transparent 35%),
        linear-gradient(135deg, #111B17 0%, #192C23 45%, #101713 100%);
}

/* AMBIENT LIGHT */

body::before,
body::after {
    content: "";
    position: fixed;
    width: 420px;
    height: 420px;
    border-radius: 50%;
    filter: blur(100px);
    pointer-events: none;
    animation: ambient 9s ease-in-out infinite alternate;
}

body::before {
    background: rgba(240,120,54,.28);
    top: -200px;
    left: -150px;
}

body::after {
    background: rgba(232,185,93,.16);
    bottom: -200px;
    right: -150px;
    animation-delay: 2s;
}

@keyframes ambient {
    from { transform: translate(0,0) scale(1); }
    to { transform: translate(45px,35px) scale(1.2); }
}

/* LOGIN CARD */

.login-container {
    position: relative;
    z-index: 2;
    width: 100%;
    max-width: 450px;
    padding: 43px 40px;
    background: #ffffff;
    border: 1px solid rgba(255,255,255,.8);
    border-radius: 22px;
    overflow: hidden;

    box-shadow:
        0 25px 70px rgba(0,0,0,.40),
        0 0 25px rgba(240,120,54,.20);

    animation: appear .8s ease both, glow 4s ease-in-out infinite;
}

.login-container::before {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;
    width: 70%;
    height: 3px;
    background: linear-gradient(90deg, transparent, #E8B95D, #F07836, transparent);
    animation: sweep 4s ease-in-out infinite;
}

@keyframes sweep {
    0%,25% { left: -120%; }
    65%,100% { left: 150%; }
}

@keyframes appear {
    from { opacity: 0; transform: translateY(25px) scale(.97); }
    to { opacity: 1; transform: translateY(0) scale(1); }
}

@keyframes glow {
    0%,100% {
        box-shadow: 0 25px 70px rgba(0,0,0,.40), 0 0 25px rgba(240,120,54,.20);
    }
    50% {
        box-shadow: 0 25px 70px rgba(0,0,0,.40), 0 0 42px rgba(240,120,54,.38);
    }
}

/* BRAND */

.brand {
    text-align: center;
    margin-bottom: 35px;
}

.brand-name {
    font-family: 'Poppins', sans-serif;
    font-size: 35px;
    font-weight: 800;
    letter-spacing: -1.5px;
    color: var(--green);
}

/* Keep the final dot orange */
.brand-name .bite {
    color: var(--orange);
}

.brand-name .dot {
    color: var(--orange);
}

.admin-label {
    display: inline-block;
    margin-top: 12px;
    padding: 7px 15px;
    border-radius: 30px;
    background: #fff0e5;
    color: var(--orange);
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 2px;
}

/* HEADING */

h1 {
    text-align: center;
    font-family: 'Poppins', sans-serif;
    color: var(--green);
    font-size: 25px;
    margin-bottom: 9px;
}

.subtitle {
    text-align: center;
    color: var(--muted);
    font-size: 13px;
    line-height: 1.7;
    margin-bottom: 30px;
}

/* FORM */

.form-group {
    margin-bottom: 21px;
}

label {
    display: block;
    margin-bottom: 9px;
    color: var(--dark);
    font-size: 13px;
    font-weight: 700;
}

input {
    width: 100%;
    height: 50px;
    padding: 0 15px;
    background: #fffdf9;
    border: 1px solid var(--border);
    border-radius: 9px;
    outline: none;
    color: var(--dark);
    font-family: inherit;
    font-size: 14px;
    transition: .25s ease;
}

input:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 3px rgba(240,120,54,.11);
}

input::placeholder {
    color: #aaa49a;
}

/* BUTTON */

.login-btn {
    width: 100%;
    height: 51px;
    margin-top: 8px;
    border: none;
    border-radius: 30px;
    background: var(--orange);
    color: white;
    font-family: inherit;
    font-size: 13px;
    font-weight: 800;
    letter-spacing: .5px;
    cursor: pointer;
    transition: .3s ease;
}

.login-btn:hover {
    background: var(--green);
    transform: translateY(-2px);
    box-shadow: 0 8px 22px rgba(36,76,58,.22);
}

/* ERROR */

.error-message {
    padding: 13px 15px;
    margin-bottom: 22px;
    border: 1px solid #f0c5b7;
    border-radius: 9px;
    background: #fff0eb;
    color: #a43e24;
    font-size: 13px;
    text-align: center;
    line-height: 1.6;
}

/* BACK LINK */

.back-link {
    display: block;
    margin-top: 25px;
    text-align: center;
    color: var(--green);
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    transition: .2s ease;
}

.back-link:hover {
    color: var(--orange);
}

/* FOOTER */

.footer {
    margin-top: 30px;
    padding-top: 20px;
    border-top: 1px solid var(--border);
    text-align: center;
    color: #999;
    font-size: 11px;
}

/* RESPONSIVE */

@media(max-width:480px) {
    body { padding: 16px; }

    .login-container {
        padding: 35px 24px;
    }

    .brand-name { font-size: 31px; }
}

@media(prefers-reduced-motion:reduce) {
    *,*::before,*::after {
        animation: none !important;
        transition: none !important;
    }
}
</style>
</head>

<body>

<div class="login-container">

    <div class="brand">
        <div class="brand-name">Quick<span class="bite">Bite</span><span class="dot">.</span></div>

        <div class="admin-label">ADMINISTRATOR PORTAL</div>
    </div>

    <h1>Welcome Back</h1>

    <p class="subtitle">
        Sign in to manage your QuickBite platform.
    </p>

    <% if (errorMessage != null) { %>
        <div class="error-message"><%= safeError %></div>
    <% } %>

    <form action="<%= ctx %>/admin/login" method="post">

        <div class="form-group">
            <label for="email">Admin Email</label>
            <input type="email" id="email" name="email"
                placeholder="Enter admin email"
                value="<%= safeEmail %>"
                maxlength="150" autocomplete="username" required>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password"
                placeholder="Enter your password"
                autocomplete="current-password" required>
        </div>

        <button type="submit" class="login-btn">
            SIGN IN TO DASHBOARD →
        </button>

    </form>

    <a href="<%= ctx %>/login" class="back-link">
        ← Back to Customer Login
    </a>

    <div class="footer">
        © <%= java.time.Year.now().getValue() %> QuickBite. Admin access only.
    </div>

</div>

</body>
</html>
