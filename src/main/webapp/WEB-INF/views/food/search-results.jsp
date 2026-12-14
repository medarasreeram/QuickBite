
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Collections" %>
<%@ page import="com.quickbite.model.Food" %>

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

    String keyword = (String) request.getAttribute("keyword");

    if (keyword == null) {
        keyword = "";
    }

    List<Food> foods =
        (List<Food>) request.getAttribute("foods");

    if (foods == null) {
        foods = Collections.emptyList();
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Food Search | QuickBite</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&display=swap"
      rel="stylesheet">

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

body {
    font-family: 'DM Sans', sans-serif;
    background: var(--cream);
    color: var(--dark);
    min-height: 100vh;
}

/* MAIN CONTAINER */

.container {
    width: 90%;
    max-width: 1200px;
    margin: 45px auto 65px;
}

/* HEADING */

.heading {
    margin-bottom: 25px;
}

.heading h1 {
    color: var(--green);
    font-size: 32px;
    font-weight: 800;
    margin-bottom: 10px;
    letter-spacing: -0.7px;
}

.heading p {
    color: #77736B;
    font-size: 15px;
    line-height: 1.7;
}

/* SEARCH FORM */

.search-form {
    display: flex;
    gap: 10px;
    margin: 25px 0 35px;
}

.search-form input {
    flex: 1;
    min-width: 0;
    padding: 15px 18px;
    border: 1px solid #E8DED0;
    border-radius: 8px;
    font-family: inherit;
    font-size: 15px;
    background: #FFFFFF;
    color: var(--dark);
    outline: none;
    transition: 0.2s ease;
}

.search-form input:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 3px rgba(240,120,54,0.10);
}

.search-form button {
    padding: 0 27px;
    border: none;
    border-radius: 8px;
    background: var(--orange);
    color: #FFFFFF;
    font-family: inherit;
    font-size: 14px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.25s ease;
}

.search-form button:hover {
    background: #D96122;
    transform: translateY(-2px);
}

/* RESULTS INFO */

.results-info {
    margin-bottom: 20px;
    color: var(--green);
    font-size: 14px;
    font-weight: 700;
}

/* FOOD GRID */

.food-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 25px;
}

.food-card {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    overflow: hidden;
    box-shadow: 0 4px 16px rgba(41,40,36,0.055);
    transition: 0.3s ease;
}

.food-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 28px rgba(240,120,54,0.15);
}

.food-image {
    width: 100%;
    height: 190px;
    object-fit: cover;
    display: block;
    background: #F0E9DF;
}

.food-details {
    padding: 19px;
}

.food-details h3 {
    color: var(--green);
    font-size: 18px;
    font-weight: 800;
    margin-bottom: 9px;
}

.restaurant-name {
    color: var(--orange);
    font-weight: 700;
    font-size: 13px;
    margin-bottom: 10px;
}

.description {
    color: #77736B;
    font-size: 13px;
    line-height: 1.6;
    min-height: 42px;
}

.food-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    margin-top: 18px;
}

.price {
    font-size: 19px;
    font-weight: 800;
    color: var(--green);
}

.veg-label {
    font-size: 11px;
    color: var(--green);
    font-weight: 800;
}

.nonveg-label {
    font-size: 11px;
    color: #B33B2E;
    font-weight: 800;
}

/* EMPTY STATE */

.empty-state {
    background: #FFFFFF;
    padding: 50px 20px;
    text-align: center;
    border: 1px solid #EFE4D5;
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(41,40,36,0.04);
}

.empty-state h2 {
    color: var(--green);
    margin-bottom: 10px;
    font-size: 22px;
}

.empty-state p {
    color: #77736B;
    font-size: 14px;
    line-height: 1.7;
}

/* BACK LINK */

.back-link {
    display: inline-block;
    margin-top: 30px;
    color: var(--orange);
    text-decoration: none;
    font-size: 14px;
    font-weight: 800;
    transition: 0.2s ease;
}

.back-link:hover {
    color: var(--green);
}

/* RESPONSIVE */

@media(max-width: 600px) {

    .container {
        width: 92%;
        margin: 30px auto 45px;
    }

    .heading h1 {
        font-size: 25px;
    }

    .search-form {
        flex-direction: column;
    }

    .search-form button {
        padding: 14px;
    }

    .food-grid {
        grid-template-columns: 1fr;
    }
}

</style>

</head>

<body>

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<main class="container">

    <section class="heading">

        <h1>Search Food Across Bengaluru</h1>

        <p>
            Discover dishes from all available QuickBite restaurants.
        </p>

    </section>

    <form class="search-form"
          action="<%= ctx %>/food-search"
          method="get">

        <input
            type="text"
            name="keyword"
            value="<%= esc(keyword) %>"
            placeholder="Search biryani, dosa, pizza..."
            required
            aria-label="Search food">

        <button type="submit">
            Search Food
        </button>

    </form>

    <% if (!keyword.trim().isEmpty()) { %>

        <p class="results-info">

            <%= foods.size() %> results found for
            "<%= esc(keyword) %>"

        </p>

    <% } %>

    <% if (foods.isEmpty()) { %>

        <div class="empty-state">

            <h2>No matching food found</h2>

            <p>
                Try another dish name, such as biryani, dosa or pizza.
            </p>

        </div>

    <% } else { %>

        <section class="food-grid">

            <% for (Food food : foods) { %>

                <article class="food-card">

                    <% if (food.getImageUrl() != null
                            && !food.getImageUrl().trim().isEmpty()) { %>

                        <img
                            class="food-image"
                            src="<%= esc(food.getImageUrl()) %>"
                            alt="<%= esc(food.getFoodName()) %>"
                            loading="lazy">

                    <% } else { %>

                        <div class="food-image"></div>

                    <% } %>

                    <div class="food-details">

                        <h3>
                            <%= esc(food.getFoodName()) %>
                        </h3>

                        <p class="restaurant-name">
                            <%= esc(food.getRestaurantName()) %>
                        </p>

                        <p class="description">
                            <%= esc(food.getDescription()) %>
                        </p>

                        <div class="food-bottom">

                            <span class="price">
                                ₹<%= food.getPrice() %>
                            </span>

                            <% if (food.isVegetarian()) { %>

                                <span class="veg-label">
                                    ● VEG
                                </span>

                            <% } else { %>

                                <span class="nonveg-label">
                                    ● NON-VEG
                                </span>

                            <% } %>

                        </div>

                    </div>

                </article>

            <% } %>

        </section>

    <% } %>

    <a href="<%= ctx %>/" class="back-link">
        ← Back to Home
    </a>

</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

</body>
</html>
