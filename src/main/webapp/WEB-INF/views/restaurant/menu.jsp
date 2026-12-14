
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.List,java.net.URI,com.quickbite.model.Food,com.quickbite.model.Restaurant" %>

<%!
    private String esc(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }

    private String safeImageUrl(String value, String fallback, String ctx) {
        if (value == null || value.trim().isEmpty()) return fallback;

        value = value.trim();

        try {
            URI uri = URI.create(value);

            if (uri.isAbsolute()) {
                String scheme = uri.getScheme();

                if ("https".equalsIgnoreCase(scheme)
                        || "http".equalsIgnoreCase(scheme)) {
                    return value;
                }

                return fallback;
            }

            if (value.startsWith("//")) return fallback;

            return ctx + "/" + value.replaceFirst("^/+", "");

        } catch (IllegalArgumentException e) {
            return fallback;
        }
    }
%>

<%
    String ctx = request.getContextPath();

    Restaurant restaurant =
        (Restaurant) request.getAttribute("restaurant");

    List<Food> foods =
        (List<Food>) request.getAttribute("foods");

    if (restaurant == null) {
        response.sendRedirect(ctx + "/restaurants");
        return;
    }

    String fallbackImage = ctx + "/assets/images/food-placeholder.png";

    String restaurantName = esc(restaurant.getRestaurantName());

    String description = restaurant.getDescription() == null
        ? "Explore the menu and discover your favourite dishes."
        : esc(restaurant.getDescription());

    String address = restaurant.getAddress() == null
        ? "Bengaluru"
        : esc(restaurant.getAddress());
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title><%= restaurantName %> | QuickBite</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
      rel="stylesheet">

<style>
:root {
    --cream: #FFF8ED;
    --orange: #F07836;
    --green: #244C3A;
    --charcoal: #292824;
    --gold: #E8B95D;
    --white: #FFFFFF;
    --muted: #77736B;
    --border: #E9DFD0;
    --soft-orange: #FFF0E5;
    --shadow: 0 8px 28px rgba(41,40,36,0.08);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: var(--cream);
    color: var(--charcoal);
    font-family: 'DM Sans', sans-serif;
}

.container {
    width: 88%;
    max-width: 1250px;
    margin: 45px auto 70px;
}

/* Restaurant banner */

.restaurant-header {
    position: relative;
    overflow: hidden;
    padding: 48px;
    border-radius: 16px;
    margin-bottom: 42px;
    background: var(--green);
    color: var(--white);
    box-shadow: var(--shadow);
}

.restaurant-header::after {
    content: "";
    position: absolute;
    width: 260px;
    height: 260px;
    right: -70px;
    top: -100px;
    border: 35px solid rgba(255,255,255,0.07);
    border-radius: 50%;
}

.restaurant-header h1 {
    position: relative;
    z-index: 1;
    font-size: clamp(30px, 4vw, 43px);
    font-weight: 800;
    margin-bottom: 13px;
}

.restaurant-header p {
    position: relative;
    z-index: 1;
    max-width: 680px;
    color: rgba(255,255,255,0.83);
    font-size: 14px;
    line-height: 1.8;
    margin-top: 7px;
}

.restaurant-location {
    color: var(--gold) !important;
    font-weight: 600;
}

/* Menu heading */

.menu-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.section-title {
    color: var(--green);
    font-size: 30px;
    font-weight: 800;
}

.menu-subtitle {
    color: var(--muted);
    font-size: 13px;
    margin-top: 6px;
}

/* Food cards */

.food-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(255px, 1fr));
    gap: 24px;
}

.food-card {
    position: relative;
    background: var(--white);
    border: 2px solid var(--border);
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 4px 15px rgba(41,40,36,0.04);
    transition: transform 0.25s ease,
                box-shadow 0.25s ease,
                border-color 0.25s ease,
                background 0.25s ease;
    cursor: pointer;
}

.food-card:hover {
    transform: translateY(-5px);
    border-color: var(--orange);
    box-shadow: 0 12px 25px rgba(240,120,54,0.12);
}

.food-card.selected {
    background: #FFF0E5;
    border-color: var(--orange);
    box-shadow: 0 8px 24px rgba(240,120,54,0.15);
}

.food-card.unavailable {
    opacity: 0.6;
    cursor: not-allowed;
}

.food-image {
    display: block;
    width: 100%;
    height: 190px;
    object-fit: cover;
    background: #F1E8DC;
    pointer-events: none;
}

.food-content {
    padding: 20px;
    pointer-events: none;
}

.category {
    display: inline-block;
    color: var(--orange);
    background: var(--soft-orange);
    font-size: 11px;
    font-weight: 700;
    padding: 5px 10px;
    border-radius: 30px;
    margin-bottom: 12px;
    text-transform: uppercase;
    letter-spacing: 0.7px;
}

.food-name {
    color: var(--charcoal);
    font-size: 18px;
    font-weight: 700;
    margin-bottom: 9px;
}

.description {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.65;
    min-height: 42px;
    margin-bottom: 16px;
}

.food-bottom {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
}

.price {
    color: var(--green);
    font-size: 20px;
    font-weight: 800;
}

.veg {
    color: #27864C;
    font-size: 12px;
    font-weight: 700;
}

.nonveg {
    color: #D94E43;
    font-size: 12px;
    font-weight: 700;
}

/* Quantity */

.selection-row {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    margin-top: 19px;
    padding-top: 15px;
    border-top: 1px solid var(--border);
    pointer-events: auto;
}

.quantity-control {
    display: none;
    align-items: center;
    gap: 12px;
    padding: 5px;
    min-width: 120px;
    justify-content: space-between;
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 50px;
    pointer-events: auto;
}

.food-card.selected .quantity-control {
    display: flex;
}

.quantity-btn {
    width: 31px;
    height: 31px;
    border: none;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s;
}

.minus-btn {
    background: #EAE4D9;
    color: var(--green);
}

.minus-btn:hover {
    background: var(--green);
    color: var(--white);
}

.plus-btn {
    background: var(--orange);
    color: var(--white);
}

.plus-btn:hover {
    background: #D96122;
    transform: scale(1.06);
}

.quantity-value {
    min-width: 17px;
    text-align: center;
    color: var(--charcoal);
    font-size: 15px;
    font-weight: 800;
}

.selection-hint {
    color: var(--muted);
    font-size: 12px;
    font-weight: 600;
}

.food-card.selected .selection-hint {
    display: none;
}

/* Add to cart */

.add-selected {
    display: block;
    margin: 38px auto 10px;
    padding: 16px 38px;
    background: var(--orange);
    color: var(--white);
    border: 2px solid var(--orange);
    border-radius: 8px;
    font-size: 15px;
    font-weight: 800;
    cursor: pointer;
    font-family: inherit;
    transition: 0.25s;
}

.add-selected:hover:not(:disabled) {
    background: #D96122;
    border-color: #D96122;
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(240,120,54,0.25);
}

.add-selected:disabled {
    background: #D5CEC3;
    border-color: #D5CEC3;
    color: #77736B;
    cursor: not-allowed;
}

/* Empty menu */

.empty {
    padding: 65px 20px;
    text-align: center;
    background: var(--white);
    border: 1px dashed #D6C8B4;
    border-radius: 14px;
    color: var(--muted);
    line-height: 1.9;
}

.empty h3 {
    color: var(--green);
    font-size: 25px;
    margin-bottom: 10px;
}

@media(max-width: 650px) {
    .container {
        width: 92%;
        margin-top: 25px;
    }

    .restaurant-header {
        padding: 30px 23px;
    }

    .section-title {
        font-size: 26px;
    }

    .food-grid {
        grid-template-columns: 1fr;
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

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<main class="container">

    <section class="restaurant-header">
        <h1><%= restaurantName %></h1>
        <p><%= description %></p>
        <p class="restaurant-location">&#128205; <%= address %></p>
    </section>

    <div class="menu-heading">
        <div>
            <h2 class="section-title">Explore Our Menu</h2>
            <p class="menu-subtitle">
                Tap any food card to select it. Adjust quantity using + and −.
            </p>
        </div>
    </div>

    <% if (foods == null || foods.isEmpty()) { %>

        <div class="empty">
            <h3>Menu Coming Soon</h3>
            <p>
                The food menu for this restaurant is being updated.
                Please check back soon.
            </p>
        </div>

    <% } else { %>

        <form action="<%= ctx %>/cart" method="post" id="menuForm">

            <input type="hidden"
                   name="restaurantId"
                   value="<%= restaurant.getRestaurantId() %>">

            <div class="food-grid">

                <% for (Food food : foods) {

                    String imageUrl = safeImageUrl(
                        food.getImageUrl(), fallbackImage, ctx
                    );

                    String foodName = esc(food.getFoodName());

                    String categoryName = food.getCategoryName() == null
                        ? "Menu Item"
                        : esc(food.getCategoryName());

                    String foodDescription = food.getDescription() == null
                        ? "A delicious selection from our menu."
                        : esc(food.getDescription());

                    boolean unavailable =
                        food.getPrice() == null || !food.isAvailable();
                %>

                    <article class="food-card <%= unavailable ? "unavailable" : "" %>"
                             data-available="<%= !unavailable %>">

                        <input type="checkbox"
                               name="foodId"
                               value="<%= food.getFoodId() %>"
                               class="food-checkbox"
                               hidden
                               <%= unavailable ? "disabled" : "" %>>

                        <input type="hidden"
                               name="quantity"
                               value="1"
                               class="quantity-input"
                               disabled>

                        <img class="food-image"
                             src="<%= esc(imageUrl) %>"
                             alt="<%= foodName %>"
                             loading="lazy"
                             onerror="this.onerror=null;this.src='<%= esc(fallbackImage) %>';">

                        <div class="food-content">

                            <div class="category"><%= categoryName %></div>

                            <h3 class="food-name"><%= foodName %></h3>

                            <p class="description"><%= foodDescription %></p>

                            <div class="food-bottom">

                                <span class="price">
                                    <%= food.getPrice() == null
                                        ? "Price unavailable"
                                        : "₹" + food.getPrice() %>
                                </span>

                                <% if (food.isVegetarian()) { %>
                                    <span class="veg">● VEG</span>
                                <% } else { %>
                                    <span class="nonveg">● NON-VEG</span>
                                <% } %>

                            </div>

                            <div class="selection-row">

                                <span class="selection-hint">
                                    Tap card to add
                                </span>

                                <div class="quantity-control">

                                    <button type="button"
                                            class="quantity-btn minus-btn"
                                            aria-label="Decrease quantity">−</button>

                                    <span class="quantity-value">1</span>

                                    <button type="button"
                                            class="quantity-btn plus-btn"
                                            aria-label="Increase quantity">+</button>

                                </div>

                            </div>

                        </div>
                    </article>

                <% } %>

            </div>

            <button type="submit"
                    class="add-selected"
                    id="addSelectedButton"
                    disabled>
                + Add Selected to Cart
            </button>

        </form>

    <% } %>

</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

<script>
const cards = document.querySelectorAll(".food-card");
const addButton = document.getElementById("addSelectedButton");

function updateAddButton() {
    const count = document.querySelectorAll(".food-checkbox:checked").length;

    if (!addButton) return;

    addButton.disabled = count === 0;

    addButton.textContent = count > 0
        ? "+ Add " + count + " Selected Item(s) to Cart"
        : "+ Add Selected to Cart";
}

cards.forEach(function(card) {

    const checkbox = card.querySelector(".food-checkbox");

    if (!checkbox || checkbox.disabled) return;

    const quantityInput = card.querySelector(".quantity-input");
    const quantityDisplay = card.querySelector(".quantity-value");
    const minusButton = card.querySelector(".minus-btn");
    const plusButton = card.querySelector(".plus-btn");

    function setSelected(selected) {
        checkbox.checked = selected;
        card.classList.toggle("selected", selected);
        quantityInput.disabled = !selected;

        if (!selected) {
            quantityInput.value = 1;
            quantityDisplay.textContent = "1";
        }

        updateAddButton();
    }

    card.addEventListener("click", function(event) {

        if (event.target.closest(".quantity-btn")) return;

        setSelected(!checkbox.checked);
    });

    minusButton.addEventListener("click", function(event) {
        event.stopPropagation();

        let quantity = parseInt(quantityInput.value, 10) || 1;

        if (quantity <= 1) {
            setSelected(false);
            return;
        }

        quantity--;
        quantityInput.value = quantity;
        quantityDisplay.textContent = quantity;
    });

    plusButton.addEventListener("click", function(event) {
        event.stopPropagation();

        let quantity = parseInt(quantityInput.value, 10) || 1;

        if (quantity < 99) {
            quantity++;
            quantityInput.value = quantity;
            quantityDisplay.textContent = quantity;
        }
    });
});

document.getElementById("menuForm")?.addEventListener("submit", function(event) {

    const selected = document.querySelectorAll(".food-checkbox:checked");

    if (selected.length === 0) {
        event.preventDefault();
        alert("Please select at least one food item.");
    }
});
</script>

</body>
</html>
