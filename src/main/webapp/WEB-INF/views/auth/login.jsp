```jsp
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
    String enteredEmail = (String) request.getAttribute("enteredEmail");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>QuickBite. | Sign In</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Poppins:wght@600;700;800&display=swap" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    min-height: 100vh;
    padding: 30px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #244C3A;
    color: #292824;
    font-family: 'DM Sans', Arial, sans-serif;
}

.page-wrapper {
    width: 100%;
    max-width: 1120px;
    min-height: 670px;
    display: grid;
    grid-template-columns: 1.08fr 0.92fr;
    overflow: hidden;
    background: #FFFFFF;
    border-radius: 24px;
    box-shadow: 0 28px 90px rgba(0,0,0,0.30);
    animation: pageEnter .65s ease both;
}

/* FOOD IMAGE SIDE */

.food-section {
    position: relative;
    min-height: 670px;
    padding: 42px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    overflow: hidden;

    background-image:
    linear-gradient(
        180deg,
        rgba(18,38,29,0.20) 0%,
        rgba(18,38,29,0.30) 35%,
        rgba(18,38,29,0.94) 100%
    ),
    url("https://tb-static.uber.com/prod/image-proc/processed_images/e8db00217d6a6a9331de6c075151231f/b92d4926516c2635a39581f43cd533a0.jpeg");

	background-size: cover;
	background-position: center;
}

.food-section::before {
    content: "";
    position: absolute;
    inset: 0;
    background:
        radial-gradient(
            circle at 15% 15%,
            rgba(240,120,54,0.25),
            transparent 40%
        );
    pointer-events: none;
}

.brand {
    position: relative;
    z-index: 2;
    width: fit-content;
    color: #FFF8ED;
    font-family: 'Poppins', sans-serif;
    font-size: 31px;
    font-weight: 800;
    letter-spacing: -1.5px;
    text-decoration: none;
}

.brand span,
.mobile-brand span {
    color: #F07836;
}

.food-content {
    position: relative;
    z-index: 2;
    animation: slideUp .8s ease both;
}

.eyebrow {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    margin-bottom: 22px;
    padding: 9px 14px;
    color: #FFE2C6;
    background: rgba(240,120,54,0.20);
    border: 1px solid rgba(255,255,255,0.28);
    border-radius: 30px;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.8px;
    text-transform: uppercase;
    backdrop-filter: blur(8px);
}

.food-content h1 {
    max-width: 480px;
    margin-bottom: 20px;
    color: #FFFFFF;
    font-family: 'Poppins', sans-serif;
    font-size: clamp(40px, 4.5vw, 59px);
    line-height: 1.16;
    letter-spacing: -2px;
}

.food-content h1 span {
    color: #F07836;
}

.food-content p {
    max-width: 410px;
    color: rgba(255,255,255,0.88);
    font-size: 15px;
    line-height: 1.9;
}

.food-tag {
    position: relative;
    z-index: 2;
    width: fit-content;
    padding: 12px 18px;
    color: #FFF8ED;
    background: rgba(255,255,255,0.13);
    border: 1px solid rgba(255,255,255,0.30);
    border-radius: 30px;
    font-size: 12px;
    font-weight: 700;
    backdrop-filter: blur(12px);
}

/* LOGIN SIDE */

.login-section {
    padding: 55px 52px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    animation: slideRight .75s ease both;
}

.mobile-brand {
    display: none;
    margin-bottom: 30px;
    color: #244C3A;
    font-family: 'Poppins', sans-serif;
    font-size: 28px;
    font-weight: 800;
    letter-spacing: -1px;
}

.login-heading {
    margin-bottom: 32px;
}

.login-heading .small-text {
    margin-bottom: 12px;
    color: #F07836;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 2px;
}

.login-heading h2 {
    margin-bottom: 10px;
    color: #244C3A;
    font-family: 'Poppins', sans-serif;
    font-size: 37px;
    font-weight: 800;
    letter-spacing: -1.5px;
}

.login-heading p {
    color: #77736B;
    font-size: 14px;
    line-height: 1.8;
}

.error {
    margin-bottom: 22px;
    padding: 13px 15px;
    color: #A52D24;
    background: #FFF0EC;
    border: 1px solid #F2C5BC;
    border-radius: 9px;
    font-size: 13px;
    line-height: 1.6;
}

.form-group {
    margin-bottom: 22px;
}

label {
    display: block;
    margin-bottom: 9px;
    color: #292824;
    font-size: 13px;
    font-weight: 700;
}

.input-box input {
    width: 100%;
    padding: 16px;
    color: #292824;
    background: #FFFDF9;
    border: 1px solid #E7DED1;
    border-radius: 10px;
    outline: none;
    font-family: inherit;
    font-size: 14px;
    transition: .25s ease;
}

.input-box input:focus {
    background: #FFFFFF;
    border-color: #F07836;
    box-shadow: 0 0 0 4px rgba(240,120,54,0.12);
}

.input-box input::placeholder {
    color: #A8A197;
}

.login-btn {
    width: 100%;
    margin-top: 10px;
    padding: 16px;
    color: #FFFFFF;
    background: #F07836;
    border: none;
    border-radius: 10px;
    font-family: inherit;
    font-size: 14px;
    font-weight: 800;
    letter-spacing: .5px;
    cursor: pointer;
    transition: .25s ease;
}

.login-btn:hover {
    background: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 10px 22px rgba(240,120,54,0.25);
}

.login-btn:active {
    transform: scale(.98);
}

.links {
    margin-top: 27px;
    color: #77736B;
    text-align: center;
    font-size: 13px;
    line-height: 2.6;
}

.links a {
    color: #244C3A;
    font-weight: 800;
    text-decoration: none;
    transition: color .2s;
}

.links a:hover {
    color: #F07836;
    text-decoration: underline;
}

.footer-note {
    margin-top: 30px;
    padding-top: 18px;
    color: #9A948A;
    border-top: 1px solid #EFE7DC;
    text-align: center;
    font-size: 11px;
}

/* ANIMATIONS */

@keyframes pageEnter {
    from {
        opacity: 0;
        transform: translateY(18px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(22px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideRight {
    from {
        opacity: 0;
        transform: translateX(18px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

/* TABLET */

@media(max-width: 850px) {
    body {
        padding: 20px;
    }

    .page-wrapper {
        max-width: 550px;
        grid-template-columns: 1fr;
    }

    .food-section {
        min-height: 310px;
        padding: 28px;
    }

    .food-content h1 {
        font-size: 38px;
    }

    .food-content p {
        font-size: 13px;
    }

    .food-tag {
        display: none;
    }

    .login-section {
        padding: 40px 35px;
    }
}

/* MOBILE */

@media(max-width: 480px) {
    body {
        padding: 12px;
    }

    .page-wrapper {
        border-radius: 16px;
    }

    .food-section {
        min-height: 245px;
        padding: 23px;
    }

    .brand {
        font-size: 24px;
    }

    .food-content h1 {
        font-size: 30px;
        margin-bottom: 10px;
    }

    .food-content p {
        font-size: 12px;
        line-height: 1.65;
    }

    .eyebrow {
        margin-bottom: 12px;
        font-size: 9px;
    }

    .login-section {
        padding: 32px 23px;
    }

    .login-heading h2 {
        font-size: 31px;
    }
}

@media(prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation-duration: .01ms !important;
        transition-duration: .01ms !important;
    }
}
</style>
</head>

<body>

<div class="page-wrapper">

    <section class="food-section">

        <a href="<%= ctx %>/index.jsp" class="brand">
            Quick<span>Bite.</span>
        </a>

        <div class="food-content">

            <div class="eyebrow">
                Bengaluru's food destination
            </div>

            <h1>
                Good Food.<br>
                Great <span>Moments.</span>
            </h1>

            <p>
                Discover the flavours of Bengaluru.
                Explore your favourite restaurants and enjoy
                delicious food with QuickBite.
            </p>

        </div>

        <div class="food-tag">
            ✦ Fresh flavours. Great moments.
        </div>

    </section>

    <section class="login-section">

        <div class="mobile-brand">
            Quick<span>Bite.</span>
        </div>

        <div class="login-heading">
            <div class="small-text">WELCOME BACK</div>
            <h2>Sign In</h2>
            <p>Enter your account details to continue your food journey.</p>
        </div>

        <% if (errorMessage != null) { %>
            <div class="error">
                <%= esc(errorMessage) %>
            </div>
        <% } %>

        <form action="<%= ctx %>/login" method="post">

            <div class="form-group">
                <label for="email">Email Address</label>

                <div class="input-box">
                    <input
                        type="email"
                        id="email"
                        name="email"
                        value="<%= esc(enteredEmail) %>"
                        placeholder="Enter your email address"
                        autocomplete="email"
                        required>
                </div>
            </div>

            <div class="form-group">
                <label for="password">Password</label>

                <div class="input-box">
                    <input
                        type="password"
                        id="password"
                        name="password"
                        placeholder="Enter your password"
                        autocomplete="current-password"
                        required>
                </div>
            </div>

            <button type="submit" class="login-btn">
                SIGN IN →
            </button>

        </form>

        <div class="links">
            Don't have an account?
            <a href="<%= ctx %>/register">Create Account</a>
            <br>
            <a href="<%= ctx %>/index.jsp">← Back to Homepage</a>
        </div>

        <div class="footer-note">
            © 2026 QuickBite. Made for food lovers.
        </div>

    </section>

</div>

</body>
</html>
```