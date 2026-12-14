
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    String dashboardCtx = request.getContextPath();

    com.quickbite.model.User dashboardAdmin =
        (com.quickbite.model.User) session.getAttribute("loggedInAdmin");

    if (dashboardAdmin == null) {
        response.sendRedirect(dashboardCtx + "/admin/login");
        return;
    }

    long totalRestaurants =
        request.getAttribute("totalRestaurants") != null
        ? (Long) request.getAttribute("totalRestaurants") : 0L;

    long totalFoodItems =
        request.getAttribute("totalFoodItems") != null
        ? (Long) request.getAttribute("totalFoodItems") : 0L;

    long totalOrders =
        request.getAttribute("totalOrders") != null
        ? (Long) request.getAttribute("totalOrders") : 0L;

    long totalCustomers =
        request.getAttribute("totalCustomers") != null
        ? (Long) request.getAttribute("totalCustomers") : 0L;

    String dashboardError =
        (String) request.getAttribute("dashboardError");

    String adminName = dashboardAdmin.getFullName() == null
        ? "Administrator" : dashboardAdmin.getFullName();

    String safeAdminName = adminName.replace("&", "&amp;")
        .replace("<", "&lt;")
        .replace(">", "&gt;")
        .replace("\"", "&quot;")
        .replace("'", "&#39;");
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | QuickBite</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Poppins:wght@500;600;700;800&display=swap"
    rel="stylesheet">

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

.dashboard-container {
    max-width: 1500px;
    margin: auto;
    padding: 48px 7%;
    min-height: calc(100vh - 75px);
}

.welcome-section {
    margin-bottom: 38px;
}

.breadcrumb {
    color: var(--muted);
    font-size: 12px;
    margin-bottom: 14px;
}

.breadcrumb span {
    color: var(--orange);
    font-weight: 700;
}

.welcome-section h1 {
    font-family: 'Poppins', sans-serif;
    font-size: clamp(28px, 4vw, 40px);
    color: var(--green);
    margin-bottom: 10px;
}

.welcome-section h1 span {
    color: var(--orange);
}

.welcome-section p {
    color: var(--muted);
    font-size: 14px;
    line-height: 1.8;
}

.welcome-section strong {
    color: var(--green);
}

.dashboard-error {
    background: #fff0eb;
    border: 1px solid #f0c5b7;
    color: #a43e24;
    padding: 14px 18px;
    border-radius: 10px;
    margin-bottom: 28px;
    font-size: 13px;
}

.section-heading {
    font-family: 'Poppins', sans-serif;
    color: var(--green);
    font-size: 21px;
    margin-bottom: 20px;
}

.stats-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 20px;
    margin-bottom: 45px;
}

.stat-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 17px;
    padding: 27px 23px;
    box-shadow: 0 7px 22px rgba(40,35,25,0.045);
    transition: 0.3s ease;
}

.stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 14px 28px rgba(40,35,25,0.09);
}

.stat-icon {
    width: 43px;
    height: 43px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #fff0e5;
    border-radius: 12px;
    font-size: 21px;
    margin-bottom: 20px;
}

.stat-label {
    color: var(--muted);
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 12px;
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
    margin-top: 8px;
}

.management-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 22px;
}

.management-card {
    display: block;
    position: relative;
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 17px;
    padding: 29px;
    text-decoration: none;
    box-shadow: 0 7px 22px rgba(40,35,25,0.045);
    transition: 0.3s ease;
    cursor: pointer;
}

.management-card:hover {
    transform: translateY(-5px);
    border-color: var(--orange);
    box-shadow: 0 14px 28px rgba(40,35,25,0.09);
}

.management-card:focus-visible {
    outline: 3px solid var(--orange);
    outline-offset: 4px;
}

.management-icon {
    width: 48px;
    height: 48px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #fff0e5;
    border-radius: 13px;
    font-size: 23px;
    margin-bottom: 19px;
}

.management-card h3 {
    font-family: 'Poppins', sans-serif;
    color: var(--green);
    font-size: 17px;
    margin-bottom: 10px;
}

.management-card p {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.8;
}

.management-link {
    display: inline-block;
    color: var(--orange);
    font-size: 12px;
    font-weight: 800;
    margin-top: 20px;
}

.dashboard-footer {
    margin-top: 48px;
    padding-top: 23px;
    border-top: 1px solid var(--border);
    color: #999;
    text-align: center;
    font-size: 11px;
}

@media (max-width: 1000px) {
    .stats-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }
}

@media (max-width: 650px) {
    .dashboard-container {
        padding: 32px 5%;
    }

    .stats-grid,
    .management-grid {
        grid-template-columns: 1fr;
    }

    .welcome-section h1 {
        font-size: 27px;
    }
}

</style>
</head>

<body>

<jsp:include page="header.jsp" />

<main class="dashboard-container">

    <section class="welcome-section">

        <div class="breadcrumb">
            Admin Panel / <span>Dashboard</span>
        </div>

        <h1>
            Admin <span>Dashboard.</span>
        </h1>

        <p>
            Welcome back,
            <strong><%= safeAdminName %></strong>.
            Manage your QuickBite platform from here.
        </p>

    </section>

    <% if (dashboardError != null) { %>
        <div class="dashboard-error">
            <%= dashboardError %>
        </div>
    <% } %>

    <h2 class="section-heading">
        Platform Overview
    </h2>

    <section class="stats-grid">

        <div class="stat-card">
            <div class="stat-icon">🍽️</div>
            <div class="stat-label">Total Restaurants</div>
            <div class="stat-value"><%= totalRestaurants %></div>
            <div class="stat-note">Restaurant records</div>
        </div>

        <div class="stat-card">
            <div class="stat-icon">🥗</div>
            <div class="stat-label">Total Food Items</div>
            <div class="stat-value"><%= totalFoodItems %></div>
            <div class="stat-note">Menu records</div>
        </div>

        <div class="stat-card">
            <div class="stat-icon">🛍️</div>
            <div class="stat-label">Total Orders</div>
            <div class="stat-value"><%= totalOrders %></div>
            <div class="stat-note">Customer orders</div>
        </div>

        <div class="stat-card">
            <div class="stat-icon">👥</div>
            <div class="stat-label">Total Customers</div>
            <div class="stat-value"><%= totalCustomers %></div>
            <div class="stat-note">Registered customer accounts</div>
        </div>

    </section>

    <h2 class="section-heading">
        Management
    </h2>

    <section class="management-grid">

        <a href="<%= dashboardCtx %>/admin/restaurants"
           class="management-card">

            <div class="management-icon">🍴</div>

            <h3>Restaurant Management</h3>

            <p>
                Add restaurants, update restaurant information,
                manage availability and control restaurant listings.
            </p>

            <span class="management-link">
                Manage Restaurants →
            </span>

        </a>

        <a href="<%= dashboardCtx %>/admin/foods"
           class="management-card">

            <div class="management-icon">🥘</div>

            <h3>Food &amp; Menu Management</h3>

            <p>
                Manage food items, prices, descriptions, categories
                and menu availability.
            </p>

            <span class="management-link">
                Manage Food Items →
            </span>

        </a>

        <a href="<%= dashboardCtx %>/admin/orders"
           class="management-card">

            <div class="management-icon">📦</div>

            <h3>Order Management</h3>

            <p>
                View customer orders and manage order status
                throughout the delivery process.
            </p>

            <span class="management-link">
                Manage Orders →
            </span>

        </a>

        <a href="<%= dashboardCtx %>/admin/customers"
           class="management-card">

            <div class="management-icon">👤</div>

            <h3>Customer Management</h3>

            <p>
                View registered customers and manage customer
                account information.
            </p>

            <span class="management-link">
                Manage Customers →
            </span>

        </a>

        <!-- REPORTS AND EARNINGS -->

        <a href="<%= dashboardCtx %>/admin/reports"
           class="management-card">

            <div class="management-icon">₹</div>

            <h3>Reports &amp; Earnings</h3>

            <p>
                Track collected revenue, today's earnings, monthly
                earnings, pending COD payments and restaurant performance.
            </p>

            <span class="management-link">
                View Reports →
            </span>

        </a>

    </section>

    <div class="dashboard-footer">
        © <%= java.time.Year.now().getValue() %> QuickBite Admin Panel
    </div>

</main>

</body>
</html>
