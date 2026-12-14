
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="com.quickbite.model.Restaurant" %>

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

    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    int restaurantCount = restaurants != null
        ? restaurants.size()
        : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Restaurants | QuickBite</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
      rel="stylesheet">

<style>
:root {
    --cream: #FFF8ED;
    --cream-dark: #F6EBDD;
    --orange: #F07836;
    --orange-dark: #D96024;
    --green: #244C3A;
    --green-light: #E7EFE8;
    --charcoal: #292824;
    --muted: #77746C;
    --gold: #E8B95D;
    --white: #FFFFFF;
    --border: #EDE2D3;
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
    background: var(--cream);
    color: var(--charcoal);
    font-family: 'DM Sans', sans-serif;
    min-height: 100vh;
}

.restaurant-page {
    width: 100%;
    overflow: hidden;
}

/* RESTAURANT HERO */

.restaurant-hero {
    width: 100%;
    min-height: 390px;
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    overflow: hidden;
    background:
        linear-gradient(rgba(20, 29, 23, 0.60), rgba(20, 29, 23, 0.72)),
        url("https://images.unsplash.com/photo-1563379091339-03246963d96c?w=2000&auto=format&fit=crop")
        center 52% / cover no-repeat;
}

.restaurant-hero-content {
    width: 90%;
    max-width: 850px;
    padding: 65px 0;
    position: relative;
    z-index: 1;
}

.hero-tag {
    display: inline-block;
    color: var(--gold);
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 19px;
}

.restaurant-hero h1 {
    color: var(--white);
    font-size: clamp(36px, 5.5vw, 65px);
    font-weight: 800;
    letter-spacing: -2px;
    line-height: 1.12;
    margin-bottom: 19px;
}

.restaurant-hero h1 span {
    color: var(--gold);
}

.restaurant-hero p {
    color: rgba(255,255,255,0.88);
    max-width: 650px;
    margin: auto;
    font-size: 16px;
    line-height: 1.8;
}

/* RESTAURANT CONTENT */

.restaurant-container {
    width: 90%;
    max-width: 1350px;
    margin: auto;
    padding: 65px 0 90px;
}

.section-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    gap: 20px;
    margin-bottom: 28px;
    flex-wrap: wrap;
}

.section-heading small {
    display: block;
    color: var(--orange);
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 1.6px;
    text-transform: uppercase;
    margin-bottom: 9px;
}

.section-heading h2 {
    color: var(--green);
    font-size: clamp(25px, 3vw, 34px);
    font-weight: 800;
    letter-spacing: -1px;
}

.restaurant-count {
    color: var(--muted);
    font-size: 14px;
    font-weight: 600;
    background: var(--green-light);
    padding: 10px 15px;
    border-radius: 30px;
}

/* SEARCH */

.search-wrapper {
    position: relative;
    margin-bottom: 32px;
}

.search-box {
    width: 100%;
    max-width: 560px;
    height: 55px;
    padding: 0 20px 0 50px;
    border: 1px solid var(--border);
    border-radius: 12px;
    outline: none;
    background: var(--white);
    color: var(--charcoal);
    font-family: inherit;
    font-size: 14px;
    transition: 0.25s ease;
}

.search-box:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 4px rgba(240,120,54,0.12);
}

.search-box::placeholder {
    color: #A49D91;
}

.search-icon {
    position: absolute;
    left: 18px;
    top: 16px;
    font-size: 21px;
    color: var(--green);
    pointer-events: none;
}

/* RESTAURANT GRID */

.restaurant-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 27px;
}

.restaurant-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 15px;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    min-width: 0;
    cursor: pointer;
    position: relative;
    outline: none;
    transition:
        transform 0.3s ease,
        box-shadow 0.3s ease,
        border-color 0.3s ease;
}

.restaurant-card:hover {
    transform: translateY(-7px);
    box-shadow: 0 17px 38px rgba(36,76,58,0.13);
    border-color: rgba(240,120,54,0.55);
}

.restaurant-card:focus-visible {
    outline: 3px solid var(--orange);
    outline-offset: 4px;
}

.restaurant-card:active {
    transform: scale(0.985);
}

/* CLICK FLASH */

.restaurant-card::after {
    content: "";
    position: absolute;
    inset: 0;
    z-index: 5;
    border-radius: 15px;
    pointer-events: none;
    opacity: 0;
    background: rgba(240,120,54,0.13);
}

.restaurant-card.card-flash {
    animation: cardFlash 0.38s ease;
}

.restaurant-card.card-flash::after {
    animation: flashOverlay 0.38s ease;
}

@keyframes cardFlash {
    0% {
        border-color: var(--border);
        box-shadow: none;
        transform: scale(1);
    }

    45% {
        border-color: var(--orange);
        box-shadow: 0 0 0 5px rgba(240,120,54,0.20),
                    0 12px 35px rgba(240,120,54,0.20);
        transform: scale(0.985);
    }

    100% {
        border-color: var(--border);
        box-shadow: none;
        transform: scale(1);
    }
}

@keyframes flashOverlay {
    0% {
        opacity: 0;
    }

    45% {
        opacity: 1;
    }

    100% {
        opacity: 0;
    }
}

/* IMAGE */

.image-wrapper {
    width: 100%;
    height: 220px;
    position: relative;
    overflow: hidden;
    background: var(--cream-dark);
}

.restaurant-image {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
    transition: transform 0.5s ease;
}

.restaurant-card:hover .restaurant-image {
    transform: scale(1.07);
}

.image-fallback {
    width: 100%;
    height: 100%;
    display: none;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 20px;
    color: var(--green);
    background: var(--green-light);
    font-size: 22px;
    font-weight: 800;
}

.restaurant-label {
    position: absolute;
    top: 15px;
    left: 15px;
    background: var(--cream);
    color: var(--green);
    padding: 8px 13px;
    border-radius: 30px;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: 0.8px;
}

/* CARD CONTENT */

.restaurant-content {
    padding: 22px;
    display: flex;
    flex-direction: column;
    flex: 1;
}

.restaurant-content h3 {
    color: var(--green);
    font-size: 19px;
    font-weight: 800;
    line-height: 1.4;
    margin-bottom: 10px;
    overflow-wrap: anywhere;
    transition: color 0.25s ease;
}

.restaurant-description {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.75;
    margin-bottom: 12px;
}

.restaurant-address {
    color: var(--muted);
    font-size: 12px;
    line-height: 1.6;
    margin-bottom: 19px;
}

.restaurant-address span {
    color: var(--orange);
    margin-right: 5px;
}

/* MENU BUTTON */

.menu-btn {
    margin-top: auto;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    width: 100%;
    padding: 13px 18px;
    background: var(--orange);
    color: var(--white);
    border-radius: 8px;
    text-decoration: none;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 0.8px;
    transition: 0.25s ease;
    position: relative;
    z-index: 6;
}

.menu-btn:hover {
    background: var(--orange-dark);
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(240,120,54,0.22);
}

.menu-btn span {
    font-size: 18px;
}

/* EMPTY STATES */

.empty-message,
.no-restaurants {
    text-align: center;
    padding: 50px 20px;
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 14px;
    color: var(--muted);
    line-height: 1.8;
}

.empty-message {
    display: none;
}

.no-restaurants {
    display: block;
}

.empty-message h3,
.no-restaurants h3 {
    color: var(--green);
    font-size: 23px;
    font-weight: 800;
    margin-bottom: 8px;
}

/* RESPONSIVE */

@media(max-width: 1000px) {
    .restaurant-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 22px;
    }
}

@media(max-width: 600px) {
    .restaurant-hero {
        min-height: 340px;
    }

    .restaurant-hero-content {
        width: 88%;
        padding: 50px 0;
    }

    .restaurant-hero h1 {
        font-size: 37px;
        letter-spacing: -1px;
    }

    .restaurant-hero p {
        font-size: 14px;
    }

    .restaurant-container {
        width: 90%;
        padding: 45px 0 60px;
    }

    .section-top {
        align-items: flex-start;
    }

    .restaurant-grid {
        grid-template-columns: 1fr;
        gap: 20px;
    }

    .image-wrapper {
        height: 215px;
    }
}

@media(prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation: none !important;
        transition: none !important;
    }
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<div class="restaurant-page">

    <section class="restaurant-hero">

        <div class="restaurant-hero-content">

            <div class="hero-tag">
                BENGALURU'S FOOD DESTINATION
            </div>

            <h1>
                Discover <span>Great Food.</span><br>
                Find Your Favourite.
            </h1>

            <p>
                Explore Bengaluru's popular restaurants, discover local
                favourites and find delicious food for every craving.
            </p>

        </div>

    </section>

    <main class="restaurant-container">

        <div class="section-top">

            <div class="section-heading">
                <small>Explore and order</small>
                <h2>Popular Restaurants</h2>
            </div>

            <div class="restaurant-count">
                <%= restaurantCount %> restaurants available
            </div>

        </div>

        <% if (restaurants != null && !restaurants.isEmpty()) { %>

            <div class="search-wrapper">

                <span class="search-icon">⌕</span>

                <input
                    type="search"
                    id="restaurantSearch"
                    class="search-box"
                    placeholder="Search restaurants by name or location..."
                    autocomplete="off"
                    aria-label="Search restaurants"
                >

            </div>

            <div class="restaurant-grid" id="restaurantGrid">

                <% for (Restaurant restaurant : restaurants) {

                    String imageUrl = restaurant.getImageUrl();

                    boolean hasImage = imageUrl != null
                        && !imageUrl.trim().isEmpty();

                    if (hasImage
                            && !imageUrl.startsWith("http://")
                            && !imageUrl.startsWith("https://")) {

                        imageUrl = ctx + "/" +
                            imageUrl.replaceFirst("^/+", "");
                    }

                    String restaurantName =
                        esc(restaurant.getRestaurantName());

                    String restaurantDescription =
                        restaurant.getDescription() != null
                            ? esc(restaurant.getDescription())
                            : "Discover delicious food and local favourites at this restaurant.";

                    String restaurantAddress =
                        restaurant.getAddress() != null
                            ? esc(restaurant.getAddress())
                            : "Bengaluru";

                    String menuUrl = ctx + "/menu?restaurantId="
                        + restaurant.getRestaurantId();
                %>

                    <article
                        class="restaurant-card"
                        tabindex="0"
                        role="link"
                        aria-label="Explore menu at <%= restaurantName %>"
                        data-menu-url="<%= menuUrl %>"
                    >

                        <div class="image-wrapper">

                            <% if (hasImage) { %>

                                <img
                                    class="restaurant-image"
                                    src="<%= esc(imageUrl) %>"
                                    alt="<%= restaurantName %>"
                                    loading="lazy"
                                    referrerpolicy="no-referrer"
                                    onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';"
                                >

                                <div class="image-fallback">
                                    <%= restaurantName %>
                                </div>

                            <% } else { %>

                                <div class="image-fallback"
                                     style="display:flex;">
                                    <%= restaurantName %>
                                </div>

                            <% } %>

                            <div class="restaurant-label">
                                BENGALURU FAVOURITE
                            </div>

                        </div>

                        <div class="restaurant-content">

                            <h3>
                                <%= restaurantName %>
                            </h3>

                            <p class="restaurant-description">
                                <%= restaurantDescription %>
                            </p>

                            <p class="restaurant-address">
                                <span>●</span>
                                <%= restaurantAddress %>
                            </p>

                            <a
                                class="menu-btn"
                                href="<%= menuUrl %>"
                            >
                                EXPLORE MENU <span>→</span>
                            </a>

                        </div>

                    </article>

                <% } %>

            </div>

            <div class="empty-message" id="noSearchResults">
                <h3>No restaurants found</h3>
                Try another restaurant name or location.
            </div>

        <% } else { %>

            <div class="no-restaurants">
                <h3>No restaurants available right now</h3>
                Please check the restaurant database.
            </div>

        <% } %>

    </main>

</div>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

<script>

/* RESTAURANT SEARCH */

const searchInput = document.getElementById("restaurantSearch");
const restaurantCards = document.querySelectorAll(".restaurant-card");
const noResults = document.getElementById("noSearchResults");

if (searchInput) {

    searchInput.addEventListener("input", function () {

        const searchValue = this.value.trim().toLowerCase();

        let visibleCount = 0;

        restaurantCards.forEach(function (card) {

            const matches =
                card.textContent.toLowerCase().includes(searchValue);

            card.style.display = matches ? "flex" : "none";

            if (matches) {
                visibleCount++;
            }
        });

        if (noResults) {
            noResults.style.display =
                visibleCount === 0 ? "block" : "none";
        }
    });
}

/* WHOLE CARD CLICK + FLASH ANIMATION */

function openRestaurantCard(card) {

    if (!card || card.classList.contains("card-opening")) {
        return;
    }

    const menuUrl = card.dataset.menuUrl;

    if (!menuUrl) {
        return;
    }

    card.classList.add("card-opening");
    card.classList.remove("card-flash");

    // Restart animation
    void card.offsetWidth;

    card.classList.add("card-flash");

    // Navigate after the flash
    setTimeout(function () {
        window.location.href = menuUrl;
    }, 300);
}

/* CLICK ANYWHERE ON THE CARD */

restaurantCards.forEach(function (card) {

    card.addEventListener("click", function (event) {

        // Prevent a nested link from navigating separately.
        const link = event.target.closest("a");

        if (link && card.contains(link)) {
            event.preventDefault();
        }

        openRestaurantCard(card);
    });

    /* KEYBOARD ACCESSIBILITY */

    card.addEventListener("keydown", function (event) {

        if (event.key === "Enter" || event.key === " ") {

            event.preventDefault();

            openRestaurantCard(card);
        }
    });

});

</script>

</body>
</html>
