
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%!
    private String esc(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String ctx = request.getContextPath();
    String errorMessage = (String) request.getAttribute("errorMessage");
    String enteredName = (String) request.getAttribute("enteredName");
    String enteredEmail = (String) request.getAttribute("enteredEmail");
    String enteredPhone = (String) request.getAttribute("enteredPhone");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>QuickBite | Create Account</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    min-height: 100vh;
    padding: 30px 20px;
    background: #FFF8ED;
    color: #292824;
    font-family: 'DM Sans', Arial, sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
}

.page-wrapper {
    width: 100%;
    max-width: 1150px;
    min-height: 720px;
    display: grid;
    grid-template-columns: 1.05fr 0.95fr;
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 22px;
    overflow: hidden;
    box-shadow: 0 20px 60px rgba(41,40,36,0.10);
    animation: pageEnter 0.7s ease both;
}

.food-section {
    position: relative;
    min-height: 720px;
    padding: 45px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    overflow: hidden;
    background:
        linear-gradient(
            180deg,
            rgba(25,54,40,0.35),
            rgba(25,54,40,0.88)
        ),
        url("https://images.unsplash.com/photo-1546833999-b9f581a1996d?auto=format&fit=crop&w=1200&q=85");
    background-size: cover;
    background-position: center;
}

.food-section::before {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(
        135deg,
        rgba(240,120,54,0.15),
        transparent 60%
    );
    pointer-events: none;
}

.brand {
    position: relative;
    z-index: 1;
    color: #FFF8ED;
    font-size: 29px;
    font-weight: 800;
    letter-spacing: -1px;
    text-decoration: none;
}

.brand span {
    color: #F07836;
}

.food-content {
    position: relative;
    z-index: 1;
    animation: slideUp 0.8s ease both;
}

.food-content .eyebrow {
    display: inline-block;
    margin-bottom: 18px;
    color: #E8B95D;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
}

.food-content h1 {
    font-size: clamp(36px, 4vw, 55px);
    line-height: 1.12;
    margin-bottom: 20px;
    color: #FFFFFF;
    letter-spacing: -1px;
}

.food-content h1 span {
    color: #F07836;
}

.food-content p {
    color: rgba(255,255,255,0.88);
    font-size: 15px;
    line-height: 1.9;
    max-width: 420px;
}

.food-tag {
    position: relative;
    z-index: 1;
    width: fit-content;
    padding: 12px 19px;
    background: rgba(255,248,237,0.13);
    border: 1px solid rgba(255,248,237,0.4);
    border-radius: 30px;
    color: #FFF8ED;
    font-size: 13px;
    font-weight: 600;
    backdrop-filter: blur(10px);
    animation: float 3s ease-in-out infinite;
}

.register-section {
    padding: 42px 48px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    animation: slideRight 0.8s ease both;
}

.register-heading {
    margin-bottom: 22px;
}

.register-heading .small-text {
    color: #F07836;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 10px;
}

.register-heading h2 {
    color: #244C3A;
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -1px;
    margin-bottom: 8px;
}

.register-heading p {
    color: #77736B;
    font-size: 13px;
    line-height: 1.7;
}

.error {
    background: #FFF0EC;
    color: #A52D24;
    border: 1px solid #F2C5BC;
    padding: 12px;
    border-radius: 8px;
    margin-bottom: 16px;
    font-size: 13px;
    line-height: 1.6;
}

.form-group {
    margin-bottom: 14px;
}

label {
    display: block;
    color: #292824;
    margin-bottom: 7px;
    font-size: 12px;
    font-weight: 700;
}

input {
    width: 100%;
    padding: 13px 14px;
    background: #FFFDF9;
    color: #292824;
    border: 1px solid #E7DED1;
    border-radius: 8px;
    outline: none;
    font-family: inherit;
    font-size: 13px;
    transition: 0.25s ease;
}

input:focus {
    border-color: #F07836;
    background: #FFFFFF;
    box-shadow: 0 0 0 3px rgba(240,120,54,0.13);
}

input::placeholder {
    color: #A8A197;
}

.register-button {
    width: 100%;
    margin-top: 12px;
    padding: 15px;
    background: #F07836;
    color: #FFFFFF;
    border: 1px solid #F07836;
    border-radius: 9px;
    font-family: inherit;
    font-size: 14px;
    font-weight: 800;
    letter-spacing: 0.5px;
    cursor: pointer;
    transition: 0.25s ease;
}

.register-button:hover {
    background: #D96122;
    border-color: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 9px 20px rgba(240,120,54,0.22);
}

.register-button:active {
    transform: scale(0.98);
}

.login-link {
    text-align: center;
    margin-top: 20px;
    color: #77736B;
    font-size: 13px;
}

.login-link a,
.home-link {
    color: #244C3A;
    text-decoration: none;
    font-weight: 800;
    transition: 0.2s;
}

.login-link a:hover,
.home-link:hover {
    color: #F07836;
    text-decoration: underline;
}

.home-link {
    display: block;
    text-align: center;
    margin-top: 17px;
    font-size: 13px;
}

.footer-note {
    margin-top: 25px;
    padding-top: 15px;
    border-top: 1px solid #EFE7DC;
    color: #9A948A;
    text-align: center;
    font-size: 11px;
}

@keyframes pageEnter {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideRight {
    from {
        opacity: 0;
        transform: translateX(20px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes float {
    0%, 100% {
        transform: translateY(0);
    }
    50% {
        transform: translateY(-7px);
    }
}

@media(max-width: 850px) {
    body {
        padding: 18px;
    }

    .page-wrapper {
        max-width: 540px;
        grid-template-columns: 1fr;
    }

    .food-section {
        min-height: 270px;
        padding: 28px;
    }

    .food-content h1 {
        font-size: 35px;
    }

    .food-content p {
        font-size: 13px;
    }

    .food-tag {
        display: none;
    }

    .register-section {
        padding: 35px 30px;
    }
}

@media(max-width: 480px) {
    body {
        padding: 12px;
    }

    .page-wrapper {
        border-radius: 15px;
    }

    .food-section {
        min-height: 230px;
        padding: 22px;
    }

    .brand {
        font-size: 23px;
    }

    .food-content h1 {
        font-size: 29px;
        margin-bottom: 10px;
    }

    .food-content p {
        font-size: 12px;
    }

    .register-section {
        padding: 28px 22px;
    }

    .register-heading h2 {
        font-size: 27px;
    }
}

@media(prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation-duration: 0.01ms !important;
        transition-duration: 0.01ms !important;
    }
}
</style>
</head>

<body>

<div class="page-wrapper">

    <section class="food-section">

        <a href="<%= ctx %>/index.jsp" class="brand">
            Quick<span>Bite</span>
        </a>

        <div class="food-content">
            <div class="eyebrow">Bengaluru's food destination</div>

            <h1>
                Discover<br>
                Delicious <span>Moments.</span>
            </h1>

            <p>
                Join QuickBite and explore your favourite food.
                Create your account and bring great flavours closer to you.
            </p>
        </div>

        <div class="food-tag">
            ✦ Your food journey starts here.
        </div>

    </section>

    <section class="register-section">

        <div class="register-heading">
            <div class="small-text">JOIN QUICKBITE</div>
            <h2>Create Account</h2>
            <p>Enter your details to get started.</p>
        </div>

        <% if (errorMessage != null) { %>
            <div class="error">
                <%= esc(errorMessage) %>
            </div>
        <% } %>

        <form action="<%= ctx %>/register" method="post">

            <div class="form-group">
                <label for="fullName">Full Name</label>
                <input
                    type="text"
                    id="fullName"
                    name="fullName"
                    maxlength="100"
                    value="<%= esc(enteredName) %>"
                    placeholder="Enter your full name"
                    autocomplete="name"
                    required>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input
                    type="email"
                    id="email"
                    name="email"
                    maxlength="150"
                    value="<%= esc(enteredEmail) %>"
                    placeholder="Enter your email"
                    autocomplete="email"
                    required>
            </div>

            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input
                    type="tel"
                    id="phone"
                    name="phone"
                    pattern="[0-9]{10}"
                    minlength="10"
                    maxlength="10"
                    value="<%= esc(enteredPhone) %>"
                    placeholder="Enter your 10-digit phone number"
                    autocomplete="tel"
                    required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    minlength="8"
                    maxlength="128"
                    placeholder="Minimum 8 characters"
                    autocomplete="new-password"
                    required>
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <input
                    type="password"
                    id="confirmPassword"
                    name="confirmPassword"
                    minlength="8"
                    maxlength="128"
                    placeholder="Re-enter your password"
                    autocomplete="new-password"
                    required>
            </div>

            <button type="submit" class="register-button">
                CREATE ACCOUNT →
            </button>

        </form>

        <div class="login-link">
            Already have an account?
            <a href="<%= ctx %>/login">Sign In</a>
        </div>

        <a class="home-link" href="<%= ctx %>/index.jsp">
            ← Back to Homepage
        </a>

        <div class="footer-note">
            © 2026 QuickBite. Made for food lovers.
        </div>

    </section>

</div>

</body>
</html>
