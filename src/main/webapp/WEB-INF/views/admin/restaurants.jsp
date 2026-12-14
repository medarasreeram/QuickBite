
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.quickbite.model.Restaurant" %>
<%@ page import="com.quickbite.model.User" %>
<%@ page import="java.math.BigDecimal" %>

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

    User admin = (User) session.getAttribute("loggedInAdmin");

    if (admin == null) {
        response.sendRedirect(ctx + "/admin/login");
        return;
    }

    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    int totalRestaurants = restaurants == null ? 0 : restaurants.size();
    int openRestaurants = 0;
    int activeRestaurants = 0;

    if (restaurants != null) {
        for (Restaurant r : restaurants) {
            if (r.isOpen()) openRestaurants++;
            if ("ACTIVE".equalsIgnoreCase(r.getStatus())) activeRestaurants++;
        }
    }

    String result = request.getParameter("result");
    String message = null;

    if ("success".equals(result)) {
        message = "Restaurant operation completed successfully.";
    } else if ("error".equals(result)) {
        message = "Unable to complete the operation. Please check the details.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Restaurant Management | QuickBite Admin</title>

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
    --muted: #77736b;
    --border: #e9dfd0;
    --white: #ffffff;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: var(--cream);
    color: var(--dark);
    font-family: 'DM Sans', sans-serif;
}

button, input, textarea, select {
    font-family: inherit;
}

.admin-container {
    max-width: 1500px;
    margin: auto;
    padding: 45px 7%;
    min-height: calc(100vh - 75px);
}

/* HEADER COMPATIBILITY */

.admin-header {
    background: var(--green) !important;
    color: white !important;
    border-bottom: none !important;
}

.admin-header a {
    color: white;
}

.admin-header a:hover {
    color: var(--gold);
}

/* PAGE HEADING */

.page-heading {
    margin-bottom: 35px;
}

.breadcrumb {
    color: var(--muted);
    font-size: 12px;
    margin-bottom: 13px;
}

.breadcrumb span {
    color: var(--orange);
    font-weight: 700;
}

.page-heading h1 {
    font-family: 'Poppins', sans-serif;
    font-size: clamp(28px, 4vw, 40px);
    color: var(--green);
    margin-bottom: 10px;
}

.page-heading h1 span {
    color: var(--orange);
}

.page-heading p {
    color: var(--muted);
    font-size: 14px;
    line-height: 1.7;
}

/* NOTIFICATIONS */

.message {
    padding: 14px 18px;
    border-radius: 10px;
    margin-bottom: 25px;
    font-size: 13px;
    font-weight: 600;
}

.success {
    background: #e8f4e9;
    color: #245c32;
    border: 1px solid #c8e3cb;
}

.error {
    background: #fff0eb;
    color: #a43e24;
    border: 1px solid #f0c5b7;
}

/* OVERVIEW */

.section-heading {
    font-family: 'Poppins', sans-serif;
    color: var(--green);
    font-size: 21px;
    margin-bottom: 20px;
}

.stats-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 20px;
    margin-bottom: 42px;
}

.stat-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 25px;
    box-shadow: 0 7px 22px rgba(40,35,25,0.045);
    transition: 0.3s ease;
}

.stat-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 28px rgba(40,35,25,0.09);
}

.stat-label {
    color: var(--muted);
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 14px;
}

.stat-value {
    color: var(--green);
    font-family: 'Poppins', sans-serif;
    font-size: 32px;
    font-weight: 800;
}

.stat-note {
    color: #999;
    font-size: 11px;
    margin-top: 7px;
}

/* FORM */

.form-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 30px;
    margin-bottom: 42px;
    box-shadow: 0 7px 22px rgba(40,35,25,0.045);
}

.form-intro {
    color: var(--muted);
    font-size: 13px;
    margin-top: -10px;
    margin-bottom: 24px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 19px;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.form-group.full {
    grid-column: 1 / -1;
}

.form-group label {
    color: var(--dark);
    font-size: 12px;
    font-weight: 700;
}

.form-group input,
.form-group textarea,
.form-group select {
    width: 100%;
    padding: 13px 15px;
    border: 1px solid var(--border);
    border-radius: 9px;
    background: #fffdf9;
    color: var(--dark);
    font-size: 13px;
    outline: none;
    transition: 0.25s ease;
}

.form-group input:focus,
.form-group textarea:focus,
.form-group select:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 3px rgba(240,120,54,0.11);
}

.form-group textarea {
    min-height: 90px;
    resize: vertical;
}

.form-actions {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
    margin-top: 24px;
}

/* BUTTONS */

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 12px 20px;
    border: none;
    border-radius: 30px;
    cursor: pointer;
    text-decoration: none;
    font-size: 12px;
    font-weight: 800;
    transition: 0.3s ease;
}

.btn-orange {
    background: var(--orange);
    color: white;
}

.btn-orange:hover {
    background: var(--green);
    transform: translateY(-2px);
}

.btn-green {
    background: var(--green);
    color: white;
}

.btn-green:hover {
    background: #35664f;
    transform: translateY(-2px);
}

.btn-light {
    background: #f6efe4;
    color: var(--green);
    border: 1px solid var(--border);
}

.btn-light:hover {
    border-color: var(--orange);
    color: var(--orange);
}

.btn-danger {
    background: #fff0eb;
    color: #ad452c;
    border: 1px solid #f0c5b7;
}

.btn-danger:hover {
    background: #fce1d8;
}

/* RESTAURANT TOOLBAR */

.restaurant-toolbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 22px;
}

.restaurant-search {
    width: 100%;
    max-width: 360px;
    padding: 14px 18px;
    background: white;
    border: 1px solid var(--border);
    border-radius: 30px;
    outline: none;
    font-size: 13px;
}

.restaurant-search:focus {
    border-color: var(--orange);
    box-shadow: 0 0 0 3px rgba(240,120,54,0.10);
}

/* RESTAURANT CARDS */

.restaurant-list {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 22px;
}

.restaurant-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 17px;
    padding: 24px;
    box-shadow: 0 7px 22px rgba(40,35,25,0.045);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.restaurant-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 30px rgba(40,35,25,0.09);
}

.restaurant-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 12px;
    margin-bottom: 20px;
}

.restaurant-name {
    font-family: 'Poppins', sans-serif;
    font-size: 18px;
    color: var(--green);
    margin-bottom: 6px;
    overflow-wrap: anywhere;
}

.restaurant-id {
    color: #999;
    font-size: 11px;
}

.status {
    display: inline-block;
    padding: 7px 12px;
    border-radius: 30px;
    font-size: 10px;
    font-weight: 800;
    white-space: nowrap;
}

.status-active {
    background: #e8f4e9;
    color: #245c32;
}

.status-inactive {
    background: #fff0eb;
    color: #a43e24;
}

.restaurant-details {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 17px;
    margin-bottom: 20px;
}

.detail-label {
    display: block;
    color: #999;
    font-size: 11px;
    margin-bottom: 5px;
}

.detail-value {
    display: block;
    color: var(--dark);
    font-size: 13px;
    font-weight: 600;
    overflow-wrap: anywhere;
}

.restaurant-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 9px;
    padding-top: 18px;
    border-top: 1px solid #f0e9df;
}

.restaurant-actions form {
    display: inline-flex;
}

/* EDIT PANEL */

.edit-panel {
    display: none;
    margin-top: 22px;
    padding-top: 22px;
    border-top: 1px solid var(--border);
}

.edit-panel.show {
    display: block;
}

.edit-heading {
    color: var(--green);
    font-family: 'Poppins', sans-serif;
    font-size: 16px;
    margin-bottom: 18px;
}

/* EMPTY STATE */

.empty-state {
    background: white;
    border: 1px solid var(--border);
    border-radius: 16px;
    padding: 45px 20px;
    text-align: center;
    color: var(--muted);
    grid-column: 1 / -1;
}

.empty-state strong {
    display: block;
    color: var(--green);
    font-family: 'Poppins', sans-serif;
    font-size: 18px;
    margin-bottom: 8px;
}

.dashboard-footer {
    margin-top: 48px;
    padding-top: 22px;
    border-top: 1px solid var(--border);
    color: #999;
    text-align: center;
    font-size: 11px;
}

@media (max-width: 900px) {
    .restaurant-list {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 650px) {
    .admin-container {
        padding: 30px 5%;
    }

    .stats-grid {
        grid-template-columns: 1fr;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .form-group.full {
        grid-column: auto;
    }

    .restaurant-toolbar {
        align-items: stretch;
        flex-direction: column;
    }

    .restaurant-search {
        max-width: none;
    }

    .restaurant-top {
        flex-direction: column;
    }
}
</style>
</head>

<body>

<jsp:include page="header.jsp" />

<main class="admin-container">

    <section class="page-heading">
        <div class="breadcrumb">
            Admin Panel / <span>Restaurant Management</span>
        </div>

        <h1>Restaurant <span>Management</span></h1>

        <p>
            Manage restaurant information, availability and listing status
            across your QuickBite platform.
        </p>
    </section>

    <% if (message != null) { %>
        <div class="message <%= "success".equals(result) ? "success" : "error" %>">
            <%= esc(message) %>
        </div>
    <% } %>

    <h2 class="section-heading">Restaurant Overview</h2>

    <section class="stats-grid">

        <div class="stat-card">
            <div class="stat-label">Total Restaurants</div>
            <div class="stat-value"><%= totalRestaurants %></div>
            <div class="stat-note">Restaurant records in the system</div>
        </div>

        <div class="stat-card">
            <div class="stat-label">Currently Open</div>
            <div class="stat-value"><%= openRestaurants %></div>
            <div class="stat-note">Accepting customer orders</div>
        </div>

        <div class="stat-card">
            <div class="stat-label">Active Listings</div>
            <div class="stat-value"><%= activeRestaurants %></div>
            <div class="stat-note">Visible active restaurant records</div>
        </div>

    </section>

    <h2 class="section-heading">Add New Restaurant</h2>

    <section class="form-card">

        <p class="form-intro">
            Enter the restaurant details to add it to QuickBite.
        </p>

        <form action="<%= ctx %>/admin/restaurants" method="post">

            <input type="hidden" name="action" value="add">

            <div class="form-grid">

                <div class="form-group">
                    <label for="restaurantName">Restaurant Name *</label>
                    <input type="text" id="restaurantName"
                           name="restaurantName" maxlength="150" required>
                </div>

                <div class="form-group">
                    <label for="city">City *</label>
                    <input type="text" id="city" name="city"
                           value="Bengaluru" maxlength="100" required>
                </div>

                <div class="form-group full">
                    <label for="description">Description</label>
                    <textarea id="description" name="description"></textarea>
                </div>

                <div class="form-group full">
                    <label for="address">Restaurant Address</label>
                    <textarea id="address" name="address"
                              maxlength="500"></textarea>
                </div>

                <div class="form-group full">
                    <label for="imageUrl">Restaurant Image URL</label>
                    <input type="url" id="imageUrl" name="imageUrl"
                           maxlength="500" placeholder="https://...">
                </div>

                <div class="form-group">
                    <label for="rating">Rating</label>
                    <input type="number" id="rating" name="rating"
                           min="0" max="5" step="0.1" value="0.0">
                </div>

                <div class="form-group">
                    <label for="deliveryTime">Estimated Delivery (Minutes)</label>
                    <input type="number" id="deliveryTime"
                           name="estimatedDeliveryMinutes"
                           min="1" value="45" required>
                </div>

                <div class="form-group">
                    <label for="minimumOrder">Minimum Order Amount (₹)</label>
                    <input type="number" id="minimumOrder"
                           name="minimumOrderAmount"
                           min="0" step="0.01" value="0.00" required>
                </div>

                <div class="form-group">
                    <label for="isOpen">Restaurant Availability</label>
                    <select id="isOpen" name="isOpen">
                        <option value="true">Open</option>
                        <option value="false">Closed</option>
                    </select>
                </div>

            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-orange">
                    + Add Restaurant
                </button>
            </div>

        </form>

    </section>

    <div class="restaurant-toolbar">
        <h2 class="section-heading" style="margin:0;">
            All Restaurants
        </h2>

        <input type="text"
               id="restaurantSearch"
               class="restaurant-search"
               placeholder="Search by restaurant name or city...">
    </div>

    <section class="restaurant-list" id="restaurantList">

        <% if (restaurants == null || restaurants.isEmpty()) { %>

            <div class="empty-state">
                <strong>No Restaurants Found</strong>
                No restaurant records are currently available.
            </div>

        <% } else { %>

            <% for (Restaurant restaurant : restaurants) {

                String status = restaurant.getStatus() == null
                    ? "INACTIVE" : restaurant.getStatus();

                String restaurantName = restaurant.getRestaurantName();
                String city = restaurant.getCity();
                String address = restaurant.getAddress();
                String description = restaurant.getDescription();
                String imageUrl = restaurant.getImageUrl();

                BigDecimal rating = restaurant.getRating();
                BigDecimal minimumOrder = restaurant.getMinimumOrderAmount();

                boolean open = restaurant.isOpen();
            %>

            <article class="restaurant-card"
                     data-search="<%= esc(
                         (restaurantName == null ? "" : restaurantName) + " " +
                         (city == null ? "" : city) + " " +
                         status
                     ).toLowerCase() %>">

                <div class="restaurant-top">

                    <div>
                        <h3 class="restaurant-name">
                            <%= esc(restaurantName) %>
                        </h3>

                        <span class="restaurant-id">
                            Restaurant ID: <%= restaurant.getRestaurantId() %>
                        </span>
                    </div>

                    <span class="status <%= "ACTIVE".equalsIgnoreCase(status)
                        ? "status-active" : "status-inactive" %>">
                        <%= esc(status) %>
                    </span>

                </div>

                <div class="restaurant-details">

                    <div>
                        <span class="detail-label">City</span>
                        <span class="detail-value"><%= esc(city) %></span>
                    </div>

                    <div>
                        <span class="detail-label">Availability</span>
                        <span class="detail-value">
                            <%= open ? "Open" : "Closed" %>
                        </span>
                    </div>

                    <div>
                        <span class="detail-label">Rating</span>
                        <span class="detail-value">
                            <%= rating == null ? "0.0" : rating.toPlainString() %> / 5
                        </span>
                    </div>

                    <div>
                        <span class="detail-label">Delivery Time</span>
                        <span class="detail-value">
                            <%= restaurant.getEstimatedDeliveryMinutes() %> minutes
                        </span>
                    </div>

                    <div>
                        <span class="detail-label">Minimum Order</span>
                        <span class="detail-value">
                            ₹<%= minimumOrder == null ? "0.00" : minimumOrder.toPlainString() %>
                        </span>
                    </div>

                    <div>
                        <span class="detail-label">Address</span>
                        <span class="detail-value"><%= esc(address) %></span>
                    </div>

                </div>

                <% if (description != null && !description.trim().isEmpty()) { %>
                    <p style="font-size:12px;color:#777;line-height:1.7;margin-bottom:18px;">
                        <%= esc(description) %>
                    </p>
                <% } %>

                <div class="restaurant-actions">

                    <button type="button"
                            class="btn btn-light"
                            onclick="toggleEdit('edit-<%= restaurant.getRestaurantId() %>')">
                        Edit Details
                    </button>

                    <form action="<%= ctx %>/admin/restaurants" method="post">
                        <input type="hidden" name="action" value="toggleOpen">
                        <input type="hidden" name="restaurantId"
                               value="<%= restaurant.getRestaurantId() %>">
                        <input type="hidden" name="isOpen"
                               value="<%= !open %>">

                        <button type="submit" class="btn btn-green">
                            <%= open ? "Close Restaurant" : "Open Restaurant" %>
                        </button>
                    </form>

                    <form action="<%= ctx %>/admin/restaurants" method="post">
                        <input type="hidden" name="action" value="toggleStatus">
                        <input type="hidden" name="restaurantId"
                               value="<%= restaurant.getRestaurantId() %>">
                        <input type="hidden" name="status"
                               value="<%= "ACTIVE".equalsIgnoreCase(status)
                                   ? "INACTIVE" : "ACTIVE" %>">

                        <button type="submit"
                                class="btn <%= "ACTIVE".equalsIgnoreCase(status)
                                    ? "btn-danger" : "btn-orange" %>">
                            <%= "ACTIVE".equalsIgnoreCase(status)
                                ? "Deactivate" : "Activate" %>
                        </button>
                    </form>

                </div>

                <div class="edit-panel"
                     id="edit-<%= restaurant.getRestaurantId() %>">

                    <h4 class="edit-heading">Edit Restaurant Details</h4>

                    <form action="<%= ctx %>/admin/restaurants" method="post">

                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="restaurantId"
                               value="<%= restaurant.getRestaurantId() %>">

                        <div class="form-grid">

                            <div class="form-group">
                                <label>Restaurant Name *</label>
                                <input type="text" name="restaurantName"
                                       value="<%= esc(restaurantName) %>"
                                       maxlength="150" required>
                            </div>

                            <div class="form-group">
                                <label>City *</label>
                                <input type="text" name="city"
                                       value="<%= esc(city) %>"
                                       maxlength="100" required>
                            </div>

                            <div class="form-group full">
                                <label>Description</label>
                                <textarea name="description"><%= esc(description) %></textarea>
                            </div>

                            <div class="form-group full">
                                <label>Address</label>
                                <textarea name="address"
                                          maxlength="500"><%= esc(address) %></textarea>
                            </div>

                            <div class="form-group full">
                                <label>Image URL</label>
                                <input type="url" name="imageUrl"
                                       value="<%= esc(imageUrl) %>"
                                       maxlength="500">
                            </div>

                            <div class="form-group">
                                <label>Rating</label>
                                <input type="number" name="rating"
                                       min="0" max="5" step="0.1"
                                       value="<%= rating == null ? "0.0" : rating.toPlainString() %>">
                            </div>

                            <div class="form-group">
                                <label>Estimated Delivery (Minutes)</label>
                                <input type="number"
                                       name="estimatedDeliveryMinutes"
                                       min="1"
                                       value="<%= restaurant.getEstimatedDeliveryMinutes() %>"
                                       required>
                            </div>

                            <div class="form-group">
                                <label>Minimum Order Amount (₹)</label>
                                <input type="number" name="minimumOrderAmount"
                                       min="0" step="0.01"
                                       value="<%= minimumOrder == null ? "0.00" : minimumOrder.toPlainString() %>"
                                       required>
                            </div>

                        </div>

                        <div class="form-actions">
                            <button type="submit" class="btn btn-orange">
                                Save Changes
                            </button>

                            <button type="button"
                                    class="btn btn-light"
                                    onclick="toggleEdit('edit-<%= restaurant.getRestaurantId() %>')">
                                Cancel
                            </button>
                        </div>

                    </form>

                </div>

            </article>

            <% } %>

        <% } %>

    </section>

    <div class="empty-state" id="noResults" style="display:none;margin-top:20px;">
        <strong>No Matching Restaurants</strong>
        Try searching with a different restaurant name or city.
    </div>

    <div class="dashboard-footer">
        © <%= java.time.Year.now().getValue() %> QuickBite Admin Panel
    </div>

</main>

<script>
function toggleEdit(id) {
    const panel = document.getElementById(id);

    if (!panel) return;

    panel.classList.toggle("show");

    if (panel.classList.contains("show")) {
        panel.scrollIntoView({
            behavior: "smooth",
            block: "nearest"
        });
    }
}

const searchInput = document.getElementById("restaurantSearch");
const cards = document.querySelectorAll(".restaurant-card");
const noResults = document.getElementById("noResults");

searchInput.addEventListener("input", function() {

    const keyword = this.value.toLowerCase().trim();
    let visible = 0;

    cards.forEach(card => {

        const text = card.dataset.search || "";
        const match = text.includes(keyword);

        card.style.display = match ? "" : "none";

        if (match) visible++;
    });

    noResults.style.display =
        visible === 0 && cards.length > 0 ? "block" : "none";
});
</script>

</body>
</html>
