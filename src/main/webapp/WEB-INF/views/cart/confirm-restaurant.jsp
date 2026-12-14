
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.LinkedHashMap" %>

<%
    Object restaurantObject = session.getAttribute("pendingRestaurantId");
    Object itemsObject = session.getAttribute("pendingItems");

    Long pendingRestaurantId = restaurantObject instanceof Number
            ? ((Number) restaurantObject).longValue() : null;

    Map<Long, Integer> pendingItems = new LinkedHashMap<>();

    if (itemsObject instanceof Map<?, ?>) {
        Map<?, ?> storedItems = (Map<?, ?>) itemsObject;

        for (Map.Entry<?, ?> entry : storedItems.entrySet()) {
            if (entry.getKey() instanceof Number
                    && entry.getValue() instanceof Number) {
                long foodId = ((Number) entry.getKey()).longValue();
                int quantity = ((Number) entry.getValue()).intValue();

                if (foodId > 0 && quantity >= 1 && quantity <= 99) {
                    pendingItems.put(foodId, quantity);
                }
            }
        }
    }

    String ctx = request.getContextPath();

    if (pendingRestaurantId == null
            || pendingRestaurantId <= 0
            || pendingItems.isEmpty()) {
        response.sendRedirect(ctx + "/restaurants");
        return;
    }

    int totalQuantity = 0;
    for (Integer quantity : pendingItems.values()) {
        totalQuantity += quantity;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Change Restaurant | QuickBite.</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
      rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    min-height: 100vh;
    color: #292824;
    font-family: 'DM Sans', Arial, sans-serif;
    background: #FFF8ED;
}

.hero {
    position: relative;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    overflow: hidden;
    background: #244C3A;
}

.hero-slides,
.hero-slide,
.hero-overlay {
    position: absolute;
    inset: 0;
}

.hero-slide {
    background-size: cover;
    background-position: center;
    opacity: 0;
    transition: opacity 1s ease;
}

.hero-slide.active {
    opacity: 1;
}

.slide-one {
    background-image: url("https://images.unsplash.com/photo-1563379091339-03246963d96c?w=2000&auto=format&fit=crop");
}

.slide-two {
    background-image: url("https://images.unsplash.com/photo-1513104890138-7c749659a591?w=2000&auto=format&fit=crop");
}

.slide-three {
    background-image: url("https://images.unsplash.com/photo-1568901346375-23c9450c58bd?w=2000&auto=format&fit=crop");
}

.slide-four {
    background-image: url("https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=2000&auto=format&fit=crop");
}

.hero-overlay {
    z-index: 1;
    background: linear-gradient(
        90deg,
        rgba(20, 38, 29, 0.88),
        rgba(20, 38, 29, 0.70) 55%,
        rgba(20, 38, 29, 0.48)
    );
}

/* CONFIRMATION CONTENT */

.hero-content {
    position: relative;
    z-index: 2;
    flex: 1;
    width: 100%;
    padding: 55px 20px 75px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.confirm-box {
    width: 100%;
    max-width: 510px;
    padding: 42px 38px;
    text-align: center;
    background: rgba(255,248,237,0.97);
    border: 1px solid rgba(255,255,255,0.65);
    border-radius: 18px;
    box-shadow: 0 22px 65px rgba(0,0,0,0.25);
    animation: appear 0.65s ease both;
}

@keyframes appear {
    from { opacity: 0; transform: translateY(24px); }
    to { opacity: 1; transform: translateY(0); }
}

.confirm-icon {
    width: 76px;
    height: 76px;
    margin: 0 auto 22px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: #FFF0E5;
    border: 1px solid #F5C6A9;
    color: #F07836;
    font-size: 36px;
}

.eyebrow {
    margin-bottom: 12px;
    color: #F07836;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
}

h1 {
    margin-bottom: 15px;
    color: #244C3A;
    font-size: 31px;
    font-weight: 800;
    letter-spacing: -0.8px;
}

.description {
    margin-bottom: 25px;
    color: #77736B;
    font-size: 14px;
    line-height: 1.8;
}

.warning {
    display: block;
    margin-top: 12px;
    color: #D96122;
    font-weight: 800;
}

.selection-info {
    margin-bottom: 25px;
    padding: 16px;
    display: flex;
    justify-content: center;
    gap: 28px;
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 10px;
}

.selection-stat {
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.selection-stat strong {
    color: #F07836;
    font-size: 23px;
    font-weight: 800;
}

.selection-stat span {
    color: #77736B;
    font-size: 11px;
    font-weight: 600;
}

.actions {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.actions form {
    width: 100%;
}

.confirm-button,
.cancel-button {
    width: 100%;
    display: block;
    padding: 15px 18px;
    border-radius: 9px;
    font-family: inherit;
    font-size: 13px;
    font-weight: 800;
    text-align: center;
    text-decoration: none;
    cursor: pointer;
    transition: 0.25s ease;
}

.confirm-button {
    background: #F07836;
    color: #FFFFFF;
    border: 1px solid #F07836;
}

.confirm-button:hover {
    background: #D96122;
    border-color: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 9px 22px rgba(240,120,54,0.22);
}

.cancel-button {
    background: transparent;
    color: #244C3A;
    border: 1px solid #DCD2C5;
}

.cancel-button:hover {
    background: #FFFFFF;
    border-color: #244C3A;
}

.hero-dots {
    position: absolute;
    z-index: 3;
    bottom: 25px;
    left: 50%;
    display: flex;
    gap: 9px;
    transform: translateX(-50%);
}

.hero-dot {
    width: 8px;
    height: 8px;
    border: none;
    border-radius: 50%;
    background: rgba(255,248,237,0.5);
    transition: 0.3s ease;
}

.hero-dot.active {
    width: 25px;
    border-radius: 10px;
    background: #F07836;
}

@media(max-width: 650px) {
    .hero-content {
        padding: 35px 16px 65px;
    }

    .confirm-box {
        padding: 34px 23px;
    }

    h1 {
        font-size: 27px;
    }

    .description {
        font-size: 13px;
    }
}

@media(prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation: none !important;
        transition: none !important;
    }
}
</style>
</head>

<body>

<main class="hero">

    <div class="hero-slides" aria-hidden="true">
        <div class="hero-slide slide-one active"></div>
        <div class="hero-slide slide-two"></div>
        <div class="hero-slide slide-three"></div>
        <div class="hero-slide slide-four"></div>
    </div>

    <div class="hero-overlay"></div>

  <jsp:include page="/WEB-INF/views/layout/header.jsp" />

    <section class="hero-content">
        <div class="confirm-box">

            <div class="confirm-icon" aria-hidden="true">↔</div>

            <div class="eyebrow">QuickBite Cart Update</div>

            <h1>Change Restaurant?</h1>

            <p class="description">
                Your cart already contains items from another restaurant.

                <span class="warning">
                    If you continue, your existing cart will be cleared.
                </span>

                The selected food items from the new restaurant will
                then be added to your cart.
            </p>

            <div class="selection-info">
                <div class="selection-stat">
                    <strong><%= pendingItems.size() %></strong>
                    <span>Selected food items</span>
                </div>

                <div class="selection-stat">
                    <strong><%= totalQuantity %></strong>
                    <span>Total quantity</span>
                </div>
            </div>

            <div class="actions">

                <form action="<%= ctx %>/cart" method="post">

                    <input type="hidden" name="restaurantId"
                           value="<%= pendingRestaurantId %>">

                    <% for (Map.Entry<Long, Integer> entry : pendingItems.entrySet()) { %>
                        <input type="hidden" name="foodId"
                               value="<%= entry.getKey() %>">

                        <input type="hidden" name="quantity"
                               value="<%= entry.getValue() %>">
                    <% } %>

                    <input type="hidden" name="confirmReplace" value="true">

                    <button type="submit" class="confirm-button">
                        YES, CHANGE RESTAURANT →
                    </button>
                </form>

                <a class="cancel-button"
                   href="<%= ctx %>/cart?cancelReplace=true">
                    Keep My Existing Cart
                </a>

            </div>
        </div>
    </section>

    <div class="hero-dots" aria-hidden="true">
        <span class="hero-dot active"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
    </div>

</main>

<script>
(function () {
    const slides = document.querySelectorAll(".hero-slide");
    const dots = document.querySelectorAll(".hero-dot");

    if (slides.length !== dots.length || slides.length === 0) return;

    let currentSlide = 0;

    function showSlide(index) {
        slides.forEach((slide, i) => {
            slide.classList.toggle("active", i === index);
            dots[i].classList.toggle("active", i === index);
        });
        currentSlide = index;
    }

    window.setInterval(function () {
        showSlide((currentSlide + 1) % slides.length);
    }, 3000);
})();
</script>

</body>
</html>
