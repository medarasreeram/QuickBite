
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.quickbite.model.Restaurant" %>
<%@ page import="com.quickbite.model.User" %>
<%@ page import="com.quickbite.dao.impl.RestaurantDAOImpl" %>

<%!
    public String esc(String value) {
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
    User loggedInUser = (User) session.getAttribute("loggedInUser");

    List<Restaurant> restaurants =
        new RestaurantDAOImpl().getBengaluruRestaurants();

    int restaurantCount = restaurants == null ? 0 : restaurants.size();

    Object cartCountObject = session.getAttribute("cartItemCount");
    int cartItemCount = 0;

    if (cartCountObject instanceof Number) {
        cartItemCount = ((Number) cartCountObject).intValue();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>QuickBite | Bengaluru Food Destination</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Poppins:wght@500;600;700;800&display=swap" rel="stylesheet">

<style>
:root {
    --cream: #FFF8ED;
    --orange: #F07836;
    --green: #244C3A;
    --dark: #292824;
    --gold: #E8B95D;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    font-family: 'DM Sans', sans-serif;
    background: var(--cream);
    color: var(--dark);
}

/* =====================================
   FULL SCREEN HERO
===================================== */

.hero {
    position: relative;
    width: 100%;
    height: 100vh;
    min-height: 650px;
    overflow: hidden;
    background: #171713;
}

.hero-slides {
    position: absolute;
    inset: 0;
}

.hero-slide {
    position: absolute;
    inset: 0;
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    opacity: 0;
    transform: scale(1.07);
    transition: opacity 1s ease, transform 4s ease;
}

.hero-slide.active {
    opacity: 1;
    transform: scale(1);
}

.hero-overlay {
    position: absolute;
    inset: 0;
    z-index: 1;
    background:
        linear-gradient(
            90deg,
            rgba(0,0,0,0.78),
            rgba(0,0,0,0.42) 60%,
            rgba(0,0,0,0.12)
        ),
        linear-gradient(
            0deg,
            rgba(0,0,0,0.28),
            transparent 55%
        );
}

/* =====================================
   TRANSPARENT NAVIGATION
===================================== */

.navbar {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    z-index: 10;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 24px 7%;
    background: transparent;
    border-bottom: 1px solid rgba(255,255,255,0.15);
}

.logo {
    font-family: 'Poppins', sans-serif;
    font-size: 29px;
    font-weight: 800;
    color: white;
    text-decoration: none;
    letter-spacing: -1px;
}

.logo span {
    color: var(--orange);
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 30px;
}

.nav-links a {
    color: white;
    text-decoration: none;
    font-size: 14px;
    font-weight: 700;
    transition: color 0.3s ease;
}

.nav-links a:hover {
    color: var(--gold);
}

.nav-button {
    background: var(--orange);
    color: white !important;
    padding: 11px 22px;
    border-radius: 30px;
    transition: 0.3s ease;
}

.nav-button:hover {
    background: var(--gold);
    color: var(--dark) !important;
}

/* =====================================
   CUSTOM QUICKBITE FOOD RUNNER CART
===================================== */

.qb-cart-link {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    text-decoration: none;
    color: white;
    font-weight: 800;
    transition: transform 0.3s ease;
}

.qb-cart-icon {
    position: relative;
    width: 55px;
    height: 48px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border-radius: 15px;
    background: rgba(255,248,237,0.13);
    border: 1px solid rgba(255,255,255,0.28);
    backdrop-filter: blur(8px);
    transition: background 0.3s ease, box-shadow 0.3s ease;
}

.qb-cart-icon svg {
    width: 45px;
    height: 36px;
    overflow: visible;
    fill: none;
    stroke: #FFF8ED;
    stroke-width: 3;
    stroke-linecap: round;
    stroke-linejoin: round;
}

.qb-cart-icon .food-box {
    fill: var(--orange);
    stroke: var(--orange);
}

.qb-cart-icon .food-detail,
.qb-cart-icon .steam {
    stroke: white;
    stroke-width: 2;
    fill: none;
}

.qb-cart-count {
    position: absolute;
    top: -8px;
    right: -8px;
    min-width: 22px;
    height: 22px;
    padding: 0 5px;
    border-radius: 50px;
    background: var(--orange);
    color: white;
    font-size: 11px;
    font-weight: 800;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 2px solid var(--cream);
    box-shadow: 0 3px 9px rgba(0,0,0,0.2);
}

.qb-cart-link:hover {
    transform: translateY(-3px);
    color: white !important;
}

.qb-cart-link:hover .qb-cart-icon {
    background: var(--green);
    box-shadow: 0 7px 22px rgba(240,120,54,0.35);
}

.qb-cart-link:hover .qb-cart-count {
    animation: qbCartBounce 0.45s ease;
}

.qb-cart-link:hover .qb-cart-icon .steam {
    animation: qbSteam 0.8s ease-in-out infinite alternate;
}

.qb-cart-link:focus-visible {
    outline: 2px solid var(--gold);
    outline-offset: 5px;
    border-radius: 12px;
}

@keyframes qbCartBounce {
    0%, 100% { transform: scale(1); }
    50% { transform: scale(1.3); }
}

@keyframes qbSteam {
    from {
        opacity: 0.45;
        transform: translateY(1px);
    }
    to {
        opacity: 1;
        transform: translateY(-3px);
    }
}

/* =====================================
   HERO CONTENT AND TEXT SLIDES
===================================== */

.hero-content {
    position: relative;
    z-index: 3;
    width: 100%;
    max-width: 1250px;
    min-height: 100vh;
    margin: auto;
    padding: 145px 7% 100px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: flex-start;
}

.hero-text-container {
    position: relative;
    width: 100%;
    min-height: 290px;
}

.hero-text-slide {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    opacity: 0;
    transform: translateY(25px);
    transition: opacity 0.8s ease, transform 0.8s ease;
    pointer-events: none;
}

.hero-text-slide.active {
    position: relative;
    opacity: 1;
    transform: translateY(0);
    pointer-events: auto;
}

.hero-tag {
    display: inline-block;
    color: var(--gold);
    font-size: 13px;
    font-weight: 800;
    letter-spacing: 3px;
    text-transform: uppercase;
    margin-bottom: 22px;
}

.hero-text-slide h1 {
    color: white;
    font-family: 'Poppins', sans-serif;
    font-size: clamp(43px, 6vw, 78px);
    font-weight: 800;
    line-height: 1.12;
    max-width: 800px;
    margin-bottom: 22px;
}

.hero-text-slide h1 span {
    color: var(--orange);
}

.hero-text-slide p {
    color: rgba(255,255,255,0.9);
    font-size: 18px;
    line-height: 1.8;
    max-width: 580px;
}

.hero-actions {
    position: relative;
    z-index: 4;
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 16px;
    margin-top: 28px;
}

.primary-button,
.secondary-button {
    display: inline-block;
    text-decoration: none;
    border-radius: 35px;
    font-weight: 800;
    transition: 0.3s ease;
}

.primary-button {
    padding: 16px 30px;
    background: var(--orange);
    color: white;
}

.primary-button:hover {
    background: var(--gold);
    color: var(--dark);
    transform: translateY(-3px);
}

.secondary-button {
    padding: 15px 29px;
    border: 1px solid rgba(255,255,255,0.8);
    color: white;
}

.secondary-button:hover {
    background: rgba(255,255,255,0.17);
    transform: translateY(-3px);
}

/* =====================================
   SLIDER DOTS
===================================== */

.hero-dots {
    position: absolute;
    z-index: 5;
    bottom: 35px;
    left: 50%;
    transform: translateX(-50%);
    display: flex;
    align-items: center;
    gap: 11px;
}

.hero-dot {
    width: 10px;
    height: 10px;
    border-radius: 20px;
    background: rgba(255,255,255,0.5);
    cursor: pointer;
    transition: 0.3s ease;
}

.hero-dot.active {
    width: 32px;
    background: var(--orange);
}

/* =====================================
   RESTAURANT SECTION
===================================== */

.restaurants-section {
    padding: 85px 7%;
    background: var(--cream);
    min-height: 500px;
}

.section-heading {
    text-align: center;
    margin-bottom: 45px;
}

.section-heading .eyebrow {
    color: var(--orange);
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 3px;
    text-transform: uppercase;
    margin-bottom: 12px;
}

.section-heading h2 {
    font-family: 'Poppins', sans-serif;
    color: var(--green);
    font-size: clamp(30px, 4vw, 44px);
    margin-bottom: 12px;
}

.section-heading p {
    color: #777;
    font-size: 15px;
}

.restaurant-toolbar {
    max-width: 650px;
    margin: 0 auto 38px;
}

.restaurant-search {
    width: 100%;
    padding: 17px 22px;
    border: 1px solid #e5dfd3;
    border-radius: 35px;
    background: white;
    font-size: 15px;
    outline: none;
    transition: 0.3s ease;
}

.restaurant-search:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 4px rgba(240,120,54,0.12);
}

.restaurant-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(255px, 1fr));
    gap: 28px;
    max-width: 1400px;
    margin: auto;
}

/* =====================================
   RESTAURANT CARDS
===================================== */

.restaurant-card {
    position: relative;
    display: block;
    overflow: hidden;
    color: var(--dark);
    text-decoration: none;
    border-radius: 19px;
    background: white;
    border: 1px solid #eee5d9;
    box-shadow: 0 7px 24px rgba(40,35,25,0.07);
    transition: transform 0.35s ease, box-shadow 0.35s ease;
}

.restaurant-card::before {
    content: "";
    position: absolute;
    inset: -3px;
    z-index: 0;
    border-radius: 22px;
    background: linear-gradient(
        120deg,
        var(--orange),
        var(--gold),
        var(--green),
        var(--orange)
    );
    background-size: 300% 300%;
    opacity: 0;
    animation: cardGlow 4s linear infinite;
    transition: opacity 0.3s ease;
}

.restaurant-card:hover::before {
    opacity: 1;
}

.restaurant-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 18px 38px rgba(240,120,54,0.2);
}

@keyframes cardGlow {
    0% { background-position: 0% 50%; }
    100% { background-position: 300% 50%; }
}

.restaurant-card-inner {
    position: relative;
    z-index: 1;
    margin: 2px;
    height: 100%;
    overflow: hidden;
    border-radius: 17px;
    background: white;
}

.restaurant-image {
    width: 100%;
    height: 215px;
    object-fit: cover;
    display: block;
    transition: transform 0.5s ease;
}

.restaurant-card:hover .restaurant-image {
    transform: scale(1.06);
}

.restaurant-content {
    padding: 21px;
}

.restaurant-content h3 {
    font-family: 'Poppins', sans-serif;
    font-size: 19px;
    margin-bottom: 9px;
    transition: color 0.3s ease;
}

.restaurant-card:hover .restaurant-content h3 {
    color: var(--orange);
}

.restaurant-content p {
    color: #777;
    font-size: 13px;
    line-height: 1.6;
    margin-bottom: 8px;
}

.restaurant-location {
    color: var(--green) !important;
    font-weight: 700;
}

.card-bottom {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 17px;
    padding-top: 14px;
    border-top: 1px solid #eee;
}

.card-bottom span:first-child {
    font-size: 12px;
    color: #777;
    font-weight: 700;
}

.card-arrow {
    width: 34px;
    height: 34px;
    border-radius: 50%;
    background: var(--orange);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 19px;
    transition: 0.3s ease;
}

.restaurant-card:hover .card-arrow {
    background: var(--green);
    transform: translateX(4px);
}

.no-results {
    display: none;
    text-align: center;
    color: #777;
    padding: 35px;
}

.restaurant-content h3.name-flash {
    animation: restaurantNameFlash 0.45s ease;
}

@keyframes restaurantNameFlash {
    0% {
        color: var(--dark);
        text-shadow: none;
        transform: scale(1);
    }
    50% {
        color: var(--orange);
        text-shadow: 0 0 12px rgba(240,120,54,0.65);
        transform: scale(1.06);
    }
    100% {
        color: var(--green);
        text-shadow: none;
        transform: scale(1);
    }
}


/* GLOBAL FOOD SEARCH */

.food-search-form {
    max-width: 750px;
    margin: 0 auto 18px;
    display: flex;
    gap: 10px;
}

.food-search-input {
    flex: 1;
    min-width: 0;
    padding: 17px 22px;
    border: 1px solid #e5dfd3;
    border-radius: 35px;
    background: white;
    font-size: 15px;
    outline: none;
    transition: 0.3s ease;
}

.food-search-input:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 4px rgba(240,120,54,0.12);
}

.food-search-button {
    padding: 0 25px;
    border: none;
    border-radius: 35px;
    background: var(--orange);
    color: white;
    font-size: 14px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.3s ease;
}

.food-search-button:hover {
    background: var(--green);
    transform: translateY(-2px);
}

.food-search-label {
    text-align: center;
    color: var(--green);
    font-size: 14px;
    font-weight: 700;
    margin-bottom: 12px;
}

@media(max-width:560px) {
    .food-search-form {
        flex-direction: column;
    }

    .food-search-button {
        padding: 15px;
    }
}


/* =====================================
   FOOTER
===================================== */

.footer {
    background: var(--green);
    color: white;
    padding: 35px 7%;
    text-align: center;
}

.footer-logo {
    font-family: 'Poppins', sans-serif;
    font-size: 24px;
    font-weight: 800;
    margin-bottom: 10px;
}

.footer-logo span {
    color: var(--gold);
}

.footer p {
    color: rgba(255,255,255,0.75);
    font-size: 13px;
}

/* =====================================
   RESPONSIVE DESIGN
===================================== */

@media (max-width: 800px) {
    .navbar {
        padding: 20px 5%;
    }

    .nav-links {
        gap: 13px;
    }

    .nav-links a {
        font-size: 12px;
    }

    .hero-content {
        padding: 140px 7% 90px;
    }

    .hero-text-slide p {
        font-size: 15px;
    }

    .restaurants-section {
        padding: 65px 5%;
    }
}

@media (max-width: 560px) {
    .hero {
        min-height: 700px;
    }

    .navbar {
        align-items: flex-start;
        flex-direction: column;
        gap: 14px;
    }

    .logo {
        font-size: 25px;
    }

    .nav-links {
        width: 100%;
        flex-wrap: wrap;
        gap: 14px;
    }

    .hero-content {
        padding-top: 170px;
    }

    .hero-text-container {
        min-height: 310px;
    }

    .hero-text-slide h1 {
        font-size: 43px;
    }

    .hero-text-slide p {
        font-size: 14px;
    }

    .primary-button,
    .secondary-button {
        padding: 13px 21px;
        font-size: 13px;
    }

    .restaurant-grid {
        grid-template-columns: 1fr;
    }
}

@media (prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation-duration: 0.01ms !important;
        transition-duration: 0.01ms !important;
    }
}
</style>
</head>

<body>

<!-- =====================================
     FULL SCREEN FOOD SLIDESHOW
===================================== -->

<section class="hero" id="home">

    <div class="hero-slides">

        <div class="hero-slide active"
             style="background-image:url('https://images.unsplash.com/photo-1563379091339-03246963d96c?w=2000&auto=format&fit=crop');">
        </div>

        <div class="hero-slide"
             style="background-image:url('https://images.unsplash.com/photo-1513104890138-7c749659a591?w=2000&auto=format&fit=crop');">
        </div>

        <div class="hero-slide"
             style="background-image:url('https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=2000&auto=format&fit=crop');">
        </div>

        <div class="hero-slide"
             style="background-image:url('https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=2000&auto=format&fit=crop');">
        </div>

    </div>

    <div class="hero-overlay"></div>

    <!-- TRANSPARENT NAVBAR -->

    <header class="navbar">

        <a href="<%= ctx %>/" class="logo">
            Quick<span>Bite.</span>
        </a>

        <nav class="nav-links">

            <a href="<%= ctx %>/">Home</a>

            <a href="#restaurants">Restaurants</a>

            <% if (loggedInUser != null) { %>

                <a href="<%= ctx %>/orders">My Orders</a>

            <% } %>

            <!-- CUSTOM QUICKBITE FOOD RUNNER CART -->

            <a href="<%= ctx %>/cart"
               class="qb-cart-link"
               aria-label="Open shopping cart">

                <span class="qb-cart-icon">

                    <svg viewBox="0 0 100 76" aria-hidden="true">

                        <!-- Bicycle wheels -->
                        <circle cx="20" cy="57" r="13"/>
                        <circle cx="77" cy="57" r="13"/>

                        <!-- Bicycle frame -->
                        <path d="M20 57 L39 29 L57 57 L77 57 L61 23 L45 23"/>
                        <path d="M39 29 L29 29 M61 23 L69 14"/>

                        <!-- Food delivery box -->
                        <rect x="39" y="3" width="39" height="24"
                              rx="5" class="food-box"/>

                        <!-- Hot food steam -->
                        <path d="M49 3 Q53 -5 57 3 M63 3 Q67 -5 71 3"
                              class="steam"/>

                        <!-- Food box detail -->
                        <path d="M47 14 Q58 9 70 14"
                              class="food-detail"/>

                    </svg>

                    <span class="qb-cart-count">
                        <%= cartItemCount %>
                    </span>

                </span>

            </a>

            <% if (loggedInUser != null) { %>

                <a href="<%= ctx %>/logout" class="nav-button">
                    Logout
                </a>

            <% } else { %>

                <a href="<%= ctx %>/login" class="nav-button">
                    Sign In
                </a>

            <% } %>

        </nav>

    </header>

    <!-- MATCHING TEXT FOR EACH IMAGE -->

    <div class="hero-content">

        <div class="hero-text-container">

            <div class="hero-text-slide active">

                <span class="hero-tag">
                    Bengaluru's food destination
                </span>

                <h1>
                    Good Food.<br>
                    Great <span>Moments.</span>
                </h1>

                <p>
                    Discover the flavours of Bengaluru.
                    Explore popular restaurants, find your favourite dishes
                    and enjoy delicious food with QuickBite.
                </p>

            </div>

            <div class="hero-text-slide">

                <span class="hero-tag">
                    A feast for every craving
                </span>

                <h1>
                    Every Bite.<br>
                    A New <span>Experience.</span>
                </h1>

                <p>
                    From delicious biryanis to irresistible favourites,
                    discover food that makes every meal memorable.
                </p>

            </div>

            <div class="hero-text-slide">

                <span class="hero-tag">
                    Your cravings, our destination
                </span>

                <h1>
                    Big Flavours.<br>
                    Better <span>Days.</span>
                </h1>

                <p>
                    Find your favourite burgers, pizzas and more.
                    Explore Bengaluru's food scene with QuickBite.
                </p>

            </div>

            <div class="hero-text-slide">

                <span class="hero-tag">
                    Fresh flavours, happy moments
                </span>

                <h1>
                    Made for<br>
                    Food <span>Lovers.</span>
                </h1>

                <p>
                    Discover delicious meals, explore popular restaurants
                    and make every food moment special.
                </p>

            </div>

        </div>

        <div class="hero-actions">

            <a href="#restaurants" class="primary-button">
                Explore Restaurants →
            </a>

            <% if (loggedInUser == null) { %>

                <a href="<%= ctx %>/register" class="secondary-button">
                    Create Account
                </a>

            <% } else { %>

                <a href="<%= ctx %>/orders" class="secondary-button">
                    View My Orders
                </a>

            <% } %>

        </div>

    </div>

    <div class="hero-dots">
        <span class="hero-dot active" data-slide="0"></span>
        <span class="hero-dot" data-slide="1"></span>
        <span class="hero-dot" data-slide="2"></span>
        <span class="hero-dot" data-slide="3"></span>
    </div>

</section>

<!-- =====================================
     RESTAURANTS
===================================== -->

<section class="restaurants-section" id="restaurants">

    <div class="section-heading">

        <div class="eyebrow">Discover Bengaluru</div>

        <h2>Explore Popular Restaurants</h2>

        <p>
            Discover restaurants and explore their menus.
            <%= restaurantCount %> restaurants available.
        </p>

    </div>

    <div class="restaurant-toolbar">

        <input
            type="text"
            id="restaurantSearch"
            class="restaurant-search"
            placeholder="Search restaurants by name or location..."
            autocomplete="off">

    </div>

    <div class="restaurant-grid" id="restaurantGrid">

        <% if (restaurants != null && !restaurants.isEmpty()) { %>

            <% for (Restaurant restaurant : restaurants) {

                String name = restaurant.getRestaurantName();
                String description = restaurant.getDescription();
                String address = restaurant.getAddress();
                String imageUrl = restaurant.getImageUrl();

                String imagePath = "";

                if (imageUrl != null && !imageUrl.trim().isEmpty()) {

                    if (imageUrl.startsWith("http://")
                            || imageUrl.startsWith("https://")) {

                        imagePath = imageUrl;

                    } else {

                        imagePath = ctx + "/" +
                            imageUrl.replaceFirst("^/+", "");

                    }
                }

                String searchText =
                    ((name == null ? "" : name) + " " +
                     (address == null ? "" : address)).toLowerCase();

            %>

                <a class="restaurant-card"
                   href="<%= ctx %>/menu?restaurantId=<%= restaurant.getRestaurantId() %>"
                   data-search="<%= esc(searchText) %>">

                    <div class="restaurant-card-inner">

                        <% if (!imagePath.isEmpty()) { %>

                            <img
                                class="restaurant-image"
                                src="<%= esc(imagePath) %>"
                                alt="<%= esc(name) %>"
                                loading="lazy"
                                onerror="this.style.display='none';">

                        <% } else { %>

                            <div style="height:215px;background:#eee5d9;display:flex;align-items:center;justify-content:center;font-size:45px;">
                                🍽️
                            </div>

                        <% } %>

                        <div class="restaurant-content">

                            <h3><%= esc(name) %></h3>

                            <% if (description != null && !description.trim().isEmpty()) { %>

                                <p><%= esc(description) %></p>

                            <% } %>

                            <% if (address != null && !address.trim().isEmpty()) { %>

                                <p class="restaurant-location">
                                    📍 <%= esc(address) %>
                                </p>

                            <% } %>

                           

                        </div>

                    </div>

                </a>

            <% } %>

        <% } else { %>

            <p style="text-align:center;grid-column:1/-1;padding:40px;">
                No restaurants are currently available.
            </p>

        <% } %>

    </div>

    <div class="no-results" id="noResults">
        No matching restaurants found. Try another search.
    </div>

</section>

<!-- =====================================
     FOOTER
===================================== -->

<footer class="footer">

    <div class="footer-logo">
        Quick<span>Bite.</span>
    </div>

    <p>
        Discover great food. Enjoy great moments.
        © <%= java.time.Year.now().getValue() %> QuickBite.
    </p>

</footer>

<!-- =====================================
     JAVASCRIPT
===================================== -->

<script>

/* SYNCHRONIZED HERO IMAGE + TEXT SLIDER */

const heroSlides = document.querySelectorAll(".hero-slide");
const heroTexts = document.querySelectorAll(".hero-text-slide");
const heroDots = document.querySelectorAll(".hero-dot");

let currentSlide = 0;
let heroTimer;

function showHeroSlide(index) {

    heroSlides.forEach(slide => {
        slide.classList.remove("active");
    });

    heroTexts.forEach(text => {
        text.classList.remove("active");
    });

    heroDots.forEach(dot => {
        dot.classList.remove("active");
    });

    currentSlide = index;

    heroSlides[currentSlide].classList.add("active");
    heroTexts[currentSlide].classList.add("active");
    heroDots[currentSlide].classList.add("active");
}

function startHeroSlider() {

    clearInterval(heroTimer);

    heroTimer = setInterval(() => {

        const nextIndex =
            (currentSlide + 1) % heroSlides.length;

        showHeroSlide(nextIndex);

    }, 3000);

}

heroDots.forEach(dot => {

    dot.addEventListener("click", function() {

        const index = Number(this.dataset.slide);

        showHeroSlide(index);

        startHeroSlider();

    });

});

startHeroSlider();

/* RESTAURANT SEARCH */

const searchInput =
    document.getElementById("restaurantSearch");

const restaurantCards =
    document.querySelectorAll(".restaurant-card");

const noResults =
    document.getElementById("noResults");

searchInput.addEventListener("input", function() {

    const searchValue =
        this.value.toLowerCase().trim();

    let visibleCount = 0;

    restaurantCards.forEach(card => {

        const searchText =
            card.dataset.search || "";

        const matches =
            searchText.includes(searchValue);

        card.style.display =
            matches ? "" : "none";

        if (matches) {
            visibleCount++;
        }

    });

    noResults.style.display =
        visibleCount === 0 ? "block" : "none";

});


/* RESTAURANT NAME CLICK FLASH */

document.querySelectorAll(".restaurant-content h3").forEach(name => {

    name.addEventListener("click", function(event) {

        event.preventDefault();

        const card = this.closest(".restaurant-card");

        this.classList.remove("name-flash");

        void this.offsetWidth;

        this.classList.add("name-flash");

        setTimeout(() => {
            window.location.href = card.href;
        }, 450);

    });

});

</script>

</body>
</html>
