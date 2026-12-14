
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.quickbite.model.Food" %>
<%@ page import="com.quickbite.model.Category" %>
<%@ page import="com.quickbite.model.Restaurant" %>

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

    List<Food> foods = (List<Food>) request.getAttribute("foods");
    List<Category> categories = (List<Category>) request.getAttribute("categories");
    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");

    String result = request.getParameter("result");
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Food & Menu Management | QuickBite Admin</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">

<style>

:root {
    --cream: #FFF8ED;
    --orange: #F07836;
    --green: #244C3A;
    --dark: #292824;
    --gold: #E8B95D;
    --muted: #77736D;
    --white: #FFFFFF;
    --border: #EEE5D9;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: var(--cream);
    color: var(--dark);
    font-family: 'DM Sans', sans-serif;
}

.page-container {
    max-width: 1450px;
    margin: auto;
    padding: 35px 5%;
}

.page-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 28px;
}

.page-heading h1 {
    font-family: 'Poppins', sans-serif;
    font-size: 29px;
    margin: 0 0 5px;
    color: var(--green);
}

.page-heading p {
    color: var(--muted);
    margin: 0;
}

.back-link {
    text-decoration: none;
    color: var(--green);
    font-weight: 700;
}

.back-link:hover {
    color: var(--orange);
}

.panel {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 18px;
    padding: 25px;
    margin-bottom: 28px;
    box-shadow: 0 5px 20px rgba(41,40,36,.04);
}

.panel h2 {
    font-family: 'Poppins', sans-serif;
    font-size: 20px;
    color: var(--green);
    margin: 0 0 20px;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 17px;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 7px;
}

.form-group.full {
    grid-column: 1 / -1;
}

.form-group label {
    font-size: 13px;
    font-weight: 700;
}

.form-group input,
.form-group select,
.form-group textarea {
    width: 100%;
    padding: 12px 13px;
    border: 1px solid var(--border);
    border-radius: 9px;
    font: inherit;
    background: #FFFCF7;
    color: var(--dark);
    outline: none;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
    border-color: var(--orange);
}

.form-group textarea {
    min-height: 75px;
    resize: vertical;
}

/* FOOD TYPE */

.check-row {
    display: flex;
    align-items: center;
    gap: 18px;
    flex-wrap: wrap;
    margin-top: 17px;
}

.check-row label {
    display: flex;
    align-items: center;
    gap: 7px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
}

.check-row input[type="radio"],
.check-row input[type="checkbox"] {
    width: 16px;
    height: 16px;
    accent-color: var(--green);
    cursor: pointer;
}

.food-type-label {
    font-size: 13px;
    font-weight: 700;
    color: var(--dark);
    margin-bottom: 9px;
}

.food-type-option {
    display: flex;
    align-items: center;
    gap: 7px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
}

.veg-dot {
    color: #238A43;
}

.nonveg-dot {
    color: #D64235;
}

/* BUTTONS */

.primary-btn,
.small-btn {
    border: 0;
    border-radius: 9px;
    padding: 12px 22px;
    background: var(--orange);
    color: white;
    font: inherit;
    font-weight: 700;
    cursor: pointer;
}

.primary-btn {
    margin-top: 20px;
}

.primary-btn:hover,
.small-btn:hover {
    background: var(--green);
}

.message {
    padding: 13px 16px;
    border-radius: 10px;
    margin-bottom: 20px;
    font-weight: 600;
}

.success {
    background: #E8F4EA;
    color: #245B32;
}

.error {
    background: #FCE9E5;
    color: #A33B2C;
}

/* SEARCH */

.food-search {
    width: 340px;
    max-width: 100%;
    padding: 12px 15px;
    border: 1px solid var(--border);
    border-radius: 9px;
    font: inherit;
    outline: none;
}

.food-search:focus {
    border-color: var(--orange);
}

/* TABLE */

.table-wrap {
    width: 100%;
    overflow-x: auto;
}

table {
    width: 100%;
    min-width: 950px;
    border-collapse: collapse;
}

th, td {
    padding: 14px 12px;
    text-align: left;
    border-bottom: 1px solid var(--border);
    vertical-align: top;
    font-size: 13px;
}

th {
    background: #FFF8ED;
    color: var(--green);
    font-weight: 700;
}

.food-name {
    font-weight: 700;
    color: var(--dark);
}

.food-description {
    color: var(--muted);
    max-width: 230px;
    margin-top: 4px;
    line-height: 1.4;
}

.status {
    display: inline-block;
    padding: 5px 10px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
}

.available {
    background: #E8F4EA;
    color: #245B32;
}

.unavailable {
    background: #FCE9E5;
    color: #A33B2C;
}

.action-cell {
    min-width: 190px;
}

.action-cell form {
    margin-bottom: 8px;
}

.edit-btn {
    background: var(--green);
}

.toggle-btn {
    background: #E8B95D;
    color: var(--dark);
}

.empty {
    text-align: center;
    padding: 35px;
    color: var(--muted);
}

@media(max-width: 850px) {
    .form-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }
}

@media(max-width: 560px) {
    .page-container {
        padding: 25px 4%;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .form-group.full {
        grid-column: auto;
    }

    .panel {
        padding: 18px;
    }
}

</style>
</head>

<body>

<jsp:include page="header.jsp" />

<main class="page-container">

    <div class="page-heading">

        <div>
            <h1>Food & Menu Management</h1>
            <p>Add, update and manage food items across your restaurants.</p>
        </div>

        <a class="back-link" href="<%= ctx %>/admin/dashboard">
            ← Dashboard
        </a>

    </div>

    <% if ("success".equals(result)) { %>

        <div class="message success">
            Your food item changes were saved successfully.
        </div>

    <% } else if ("error".equals(result)) { %>

        <div class="message error">
            Unable to save the changes. Please check the entered details.
        </div>

    <% } %>

    <!-- ADD FOOD ITEM -->

    <section class="panel">

        <h2>Add New Food Item</h2>

        <form action="<%= ctx %>/admin/foods" method="post">

            <input type="hidden" name="action" value="add">

            <div class="form-grid">

                <div class="form-group">

                    <label>Restaurant *</label>

                    <select name="restaurantId" required>

                        <option value="">Choose restaurant</option>

                        <% if (restaurants != null) {
                            for (Restaurant restaurant : restaurants) { %>

                                <option value="<%= restaurant.getRestaurantId() %>">
                                    <%= esc(restaurant.getRestaurantName()) %>
                                </option>

                        <%  }
                        } %>

                    </select>

                </div>

                <div class="form-group">

                    <label>Category</label>

                    <select name="categoryId">

                        <option value="">Choose category</option>

                        <% if (categories != null) {
                            for (Category category : categories) { %>

                                <option value="<%= category.getCategoryId() %>">
                                    <%= esc(category.getCategoryName()) %>
                                </option>

                        <%  }
                        } %>

                    </select>

                </div>

                <div class="form-group">

                    <label>Food Name *</label>

                    <input type="text"
                           name="foodName"
                           maxlength="150"
                           required>

                </div>

                <div class="form-group">

                    <label>Price (₹) *</label>

                    <input type="number"
                           name="price"
                           min="0.01"
                           step="0.01"
                           required>

                </div>

                <div class="form-group">

                    <label>Preparation Time (minutes)</label>

                    <input type="number"
                           name="preparationMinutes"
                           min="0"
                           value="0">

                </div>

                <div class="form-group">

                    <label>Image URL</label>

                    <input type="url"
                           name="imageUrl"
                           maxlength="500"
                           placeholder="https://...">

                </div>

                <div class="form-group full">

                    <label>Description</label>

                    <textarea name="description"
                              placeholder="Describe the food item..."></textarea>

                </div>

            </div>

            <!-- VEGETARIAN / NON-VEGETARIAN -->

            <div style="margin-top:20px;">

                <div class="food-type-label">
                    Food Type *
                </div>

                <div class="check-row" style="margin-top:0;">

                    <label class="food-type-option">

                        <input type="radio"
                               name="vegetarian"
                               value="true"
                               required>

                        <span class="veg-dot">🟢</span>
                        Vegetarian

                    </label>

                    <label class="food-type-option">

                        <input type="radio"
                               name="vegetarian"
                               value="false"
                               required>

                        <span class="nonveg-dot">🔴</span>
                        Non-Vegetarian

                    </label>

                </div>

            </div>

            <!-- AVAILABILITY -->

            <div class="check-row">

                <label>
                    <input type="checkbox"
                           name="available"
                           value="true"
                           checked>
                    Available
                </label>

            </div>

            <button type="submit" class="primary-btn">
                + Add Food Item
            </button>

        </form>

    </section>

    <!-- ALL FOOD ITEMS -->

    <section class="panel">

        <div style="display:flex; justify-content:space-between; align-items:center; gap:15px; flex-wrap:wrap; margin-bottom:20px;">

            <h2 style="margin:0;">
                All Food Items (<%= foods == null ? 0 : foods.size() %>)
            </h2>

            <input
                type="text"
                id="foodSearch"
                class="food-search"
                placeholder="Search food, restaurant or category..."
                oninput="filterFoods()">

        </div>

        <div class="table-wrap">

            <table>

                <thead>

                    <tr>
                        <th>ID</th>
                        <th>Food Item</th>
                        <th>Restaurant</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>Type</th>
                        <th>Availability</th>
                        <th>Actions</th>
                    </tr>

                </thead>

                <tbody>

                <% if (foods != null && !foods.isEmpty()) {
                    for (Food food : foods) { %>

                    <!-- FOOD ROW -->

                    <tr class="food-main-row"
                        data-edit-id="edit-<%= food.getFoodId() %>"
                        data-search="<%= esc(
                            (food.getFoodName() == null ? "" : food.getFoodName()) + " " +
                            (food.getRestaurantName() == null ? "" : food.getRestaurantName()) + " " +
                            (food.getCategoryName() == null ? "" : food.getCategoryName())
                        ) %>">

                        <td><%= food.getFoodId() %></td>

                        <td>

                            <div class="food-name">
                                <%= esc(food.getFoodName()) %>
                            </div>

                            <div class="food-description">
                                <%= esc(food.getDescription()) %>
                            </div>

                        </td>

                        <td>
                            <%= esc(food.getRestaurantName()) %>
                        </td>

                        <td>
                            <%= esc(food.getCategoryName()) %>
                        </td>

                        <td>
                            ₹<%= food.getPrice() == null ? "0.00" : food.getPrice().toPlainString() %>
                        </td>

                        <td>

                            <% if (food.isVegetarian()) { %>

                                <span class="veg-dot">🟢</span> Vegetarian

                            <% } else { %>

                                <span class="nonveg-dot">🔴</span> Non-vegetarian

                            <% } %>

                        </td>

                        <td>

                            <% if (food.isAvailable()) { %>

                                <span class="status available">
                                    Available
                                </span>

                            <% } else { %>

                                <span class="status unavailable">
                                    Unavailable
                                </span>

                            <% } %>

                        </td>

                        <td class="action-cell">

                            <button type="button"
                                    class="small-btn edit-btn"
                                    onclick="document.getElementById('edit-<%= food.getFoodId() %>').style.display='table-row'">

                                Edit

                            </button>

                            <form action="<%= ctx %>/admin/foods" method="post">

                                <input type="hidden"
                                       name="action"
                                       value="toggleAvailability">

                                <input type="hidden"
                                       name="foodId"
                                       value="<%= food.getFoodId() %>">

                                <input type="hidden"
                                       name="available"
                                       value="<%= !food.isAvailable() %>">

                                <button type="submit"
                                        class="small-btn toggle-btn">

                                    <%= food.isAvailable() ? "Mark Unavailable" : "Mark Available" %>

                                </button>

                            </form>

                        </td>

                    </tr>

                    <!-- EDIT FOOD ROW -->

                    <tr id="edit-<%= food.getFoodId() %>"
                        class="food-edit-row"
                        style="display:none;">

                        <td colspan="8">

                            <form action="<%= ctx %>/admin/foods" method="post">

                                <input type="hidden"
                                       name="action"
                                       value="update">

                                <input type="hidden"
                                       name="foodId"
                                       value="<%= food.getFoodId() %>">

                                <div class="form-grid">

                                    <div class="form-group">

                                        <label>Restaurant</label>

                                        <select name="restaurantId" required>

                                            <% if (restaurants != null) {
                                                for (Restaurant restaurant : restaurants) { %>

                                                    <option value="<%= restaurant.getRestaurantId() %>"
                                                        <%= restaurant.getRestaurantId() == food.getRestaurantId() ? "selected" : "" %>>

                                                        <%= esc(restaurant.getRestaurantName()) %>

                                                    </option>

                                            <%  }
                                            } %>

                                        </select>

                                    </div>

                                    <div class="form-group">

                                        <label>Category</label>

                                        <select name="categoryId">

                                            <option value="">No category</option>

                                            <% if (categories != null) {
                                                for (Category category : categories) { %>

                                                    <option value="<%= category.getCategoryId() %>"
                                                        <%= food.getCategoryId() != null && category.getCategoryId() == food.getCategoryId() ? "selected" : "" %>>

                                                        <%= esc(category.getCategoryName()) %>

                                                    </option>

                                            <%  }
                                            } %>

                                        </select>

                                    </div>

                                    <div class="form-group">

                                        <label>Food Name</label>

                                        <input type="text"
                                               name="foodName"
                                               maxlength="150"
                                               value="<%= esc(food.getFoodName()) %>"
                                               required>

                                    </div>

                                    <div class="form-group">

                                        <label>Price (₹)</label>

                                        <input type="number"
                                               name="price"
                                               min="0.01"
                                               step="0.01"
                                               value="<%= food.getPrice() == null ? "" : food.getPrice().toPlainString() %>"
                                               required>

                                    </div>

                                    <div class="form-group">

                                        <label>Preparation Time</label>

                                        <input type="number"
                                               name="preparationMinutes"
                                               min="0"
                                               value="<%= food.getPreparationMinutes() %>">

                                    </div>

                                    <div class="form-group">

                                        <label>Image URL</label>

                                        <input type="url"
                                               name="imageUrl"
                                               maxlength="500"
                                               value="<%= esc(food.getImageUrl()) %>">

                                    </div>

                                    <div class="form-group full">

                                        <label>Description</label>

                                        <textarea name="description"><%= esc(food.getDescription()) %></textarea>

                                    </div>

                                </div>

                                <!-- EDIT FOOD TYPE -->

                                <div style="margin-top:20px;">

                                    <div class="food-type-label">
                                        Food Type *
                                    </div>

                                    <div class="check-row" style="margin-top:0;">

                                        <label class="food-type-option">

                                            <input type="radio"
                                                   name="vegetarian"
                                                   value="true"
                                                   required
                                                   <%= food.isVegetarian() ? "checked" : "" %>>

                                            <span class="veg-dot">🟢</span>
                                            Vegetarian

                                        </label>

                                        <label class="food-type-option">

                                            <input type="radio"
                                                   name="vegetarian"
                                                   value="false"
                                                   required
                                                   <%= !food.isVegetarian() ? "checked" : "" %>>

                                            <span class="nonveg-dot">🔴</span>
                                            Non-Vegetarian

                                        </label>

                                    </div>

                                </div>

                                <div class="check-row">

                                    <label>

                                        <input type="checkbox"
                                               name="available"
                                               value="true"
                                               <%= food.isAvailable() ? "checked" : "" %>>

                                        Available

                                    </label>

                                </div>

                                <button type="submit" class="primary-btn">
                                    Save Changes
                                </button>

                                <button type="button"
                                        class="small-btn"
                                        onclick="document.getElementById('edit-<%= food.getFoodId() %>').style.display='none'">

                                    Cancel

                                </button>

                            </form>

                        </td>

                    </tr>

                <%  }
                   } else { %>

                    <tr>
                        <td colspan="8" class="empty">
                            No food items found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    </section>

</main>

<script>

function filterFoods() {

    const searchValue = document
        .getElementById("foodSearch")
        .value
        .toLowerCase()
        .trim();

    const rows = document.querySelectorAll(".food-main-row");

    rows.forEach(function(row) {

        const searchText = (row.dataset.search || "").toLowerCase();

        const match = searchText.includes(searchValue);

        row.style.display = match ? "" : "none";

        const editRow = document.getElementById(row.dataset.editId);

        if (editRow && !match) {
            editRow.style.display = "none";
        }

    });

}

</script>

</body>
</html>
