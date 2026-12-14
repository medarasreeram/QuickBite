
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,java.math.BigDecimal" %>

<%!
    private String money(Object value) {
        if (value == null) return "0.00";
        return String.format(java.util.Locale.US, "%,.2f",
            new BigDecimal(value.toString()));
    }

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
    if (session.getAttribute("loggedInAdmin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login");
        return;
    }

    String ctx = request.getContextPath();

    BigDecimal totalRevenue =
        (BigDecimal) request.getAttribute("totalRevenue");
    BigDecimal todayRevenue =
        (BigDecimal) request.getAttribute("todayRevenue");
    BigDecimal monthlyRevenue =
        (BigDecimal) request.getAttribute("monthlyRevenue");
    BigDecimal pendingAmount =
        (BigDecimal) request.getAttribute("pendingAmount");

    if (totalRevenue == null) totalRevenue = BigDecimal.ZERO;
    if (todayRevenue == null) todayRevenue = BigDecimal.ZERO;
    if (monthlyRevenue == null) monthlyRevenue = BigDecimal.ZERO;
    if (pendingAmount == null) pendingAmount = BigDecimal.ZERO;

    Long totalOrders = (Long) request.getAttribute("totalOrders");
    if (totalOrders == null) totalOrders = 0L;

    List<Map<String, Object>> restaurants =
        (List<Map<String, Object>>) request.getAttribute("restaurantPerformance");

    List<Map<String, Object>> daily =
        (List<Map<String, Object>>) request.getAttribute("dailyEarnings");

    if (restaurants == null) restaurants = new ArrayList<>();
    if (daily == null) daily = new ArrayList<>();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reports &amp; Earnings | QuickBite Admin</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Poppins:wght@500;600;700;800&display=swap" rel="stylesheet">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    background: #FFF8ED;
    color: #292824;
    font-family: 'DM Sans', sans-serif;
}

.reports-container {
    width: min(1400px, 94%);
    margin: 38px auto 65px;
}

.page-heading {
    margin-bottom: 27px;
}

.page-heading h1 {
    font-family: 'Poppins', sans-serif;
    font-size: 30px;
    color: #244C3A;
}

.page-heading p {
    color: #77736C;
    margin-top: 7px;
    font-size: 14px;
}

.revenue-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 18px;
    margin-bottom: 25px;
}

.revenue-card {
    background: #fff;
    border: 1px solid #eee4d6;
    border-radius: 17px;
    padding: 23px;
    box-shadow: 0 5px 18px rgba(55, 43, 25, .045);
}

.revenue-card .card-label {
    font-size: 13px;
    color: #77736C;
    font-weight: 600;
}

.revenue-card h2 {
    font-family: 'Poppins', sans-serif;
    font-size: 27px;
    margin-top: 13px;
    color: #244C3A;
    overflow-wrap: anywhere;
}

.revenue-card.pending h2 {
    color: #D66B2E;
}

.revenue-card .card-note {
    font-size: 12px;
    color: #89847C;
    margin-top: 9px;
}

.panel {
    background: #fff;
    border: 1px solid #eee4d6;
    border-radius: 17px;
    padding: 24px;
    margin-bottom: 23px;
    box-shadow: 0 5px 18px rgba(55, 43, 25, .04);
}

.panel-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 20px;
}

.panel-heading h2 {
    font-family: 'Poppins', sans-serif;
    font-size: 18px;
    color: #244C3A;
}

.panel-heading span {
    color: #89847C;
    font-size: 12px;
}

.chart-container {
    height: 290px;
    position: relative;
}

.table-wrap {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 560px;
}

th {
    text-align: left;
    color: #77736C;
    background: #FFF8ED;
    font-size: 12px;
    padding: 14px;
    font-weight: 700;
}

td {
    padding: 15px 14px;
    border-bottom: 1px solid #f0e9df;
    font-size: 13px;
}

td:first-child {
    font-weight: 700;
    color: #292824;
}

.amount {
    font-weight: 800;
    color: #244C3A;
}

.empty-message {
    text-align: center;
    padding: 28px;
    color: #89847C;
}

.back-link {
    display: inline-block;
    margin-bottom: 20px;
    color: #244C3A;
    text-decoration: none;
    font-weight: 700;
    font-size: 13px;
}

.back-link:hover {
    color: #F07836;
}

@media(max-width: 950px) {
    .revenue-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width: 550px) {
    .revenue-grid {
        grid-template-columns: 1fr;
    }

    .page-heading h1 {
        font-size: 24px;
    }

    .panel {
        padding: 16px;
    }

    .revenue-card {
        padding: 19px;
    }
}
</style>
</head>

<body>

<jsp:include page="header.jsp" />

<main class="reports-container">

    <a class="back-link" href="<%= ctx %>/admin/dashboard">
        ← Back to Dashboard
    </a>

    <section class="page-heading">
        <h1>Reports &amp; Earnings</h1>
        <p>Track collected payments, pending COD amounts and restaurant performance.</p>
    </section>

    <section class="revenue-grid">

        <div class="revenue-card">
            <div class="card-label">Total Collected Revenue</div>
            <h2>₹<%= money(totalRevenue) %></h2>
            <div class="card-note">Payments marked as PAID</div>
        </div>

        <div class="revenue-card">
            <div class="card-label">Today's Earnings</div>
            <h2>₹<%= money(todayRevenue) %></h2>
            <div class="card-note">Payments collected today</div>
        </div>

        <div class="revenue-card">
            <div class="card-label">This Month's Earnings</div>
            <h2>₹<%= money(monthlyRevenue) %></h2>
            <div class="card-note">Payments collected this month</div>
        </div>

        <div class="revenue-card pending">
            <div class="card-label">Pending COD Payments</div>
            <h2>₹<%= money(pendingAmount) %></h2>
            <div class="card-note">Payments awaiting collection</div>
        </div>

    </section>

    <section class="revenue-grid" style="grid-template-columns:1fr;">
        <div class="revenue-card">
            <div class="card-label">Total Orders</div>
            <h2><%= totalOrders %></h2>
            <div class="card-note">All orders recorded in QuickBite</div>
        </div>
    </section>

    <section class="panel">
        <div class="panel-heading">
            <h2>Daily Earnings</h2>
            <span>Last 7 days · Collected payments</span>
        </div>

        <div class="chart-container">
            <canvas id="dailyRevenueChart"></canvas>
        </div>
    </section>

    <section class="panel">
        <div class="panel-heading">
            <h2>Restaurant Performance</h2>
            <span>Sorted by collected revenue</span>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Restaurant</th>
                        <th>Total Orders</th>
                        <th>Collected Revenue</th>
                    </tr>
                </thead>

                <tbody>
                <% if (restaurants.isEmpty()) { %>
                    <tr>
                        <td colspan="3" class="empty-message">
                            No restaurant data available.
                        </td>
                    </tr>
                <% } else {
                    for (Map<String, Object> item : restaurants) {
                %>
                    <tr>
                        <td><%= esc(String.valueOf(item.get("restaurantName"))) %></td>
                        <td><%= item.get("totalOrders") %></td>
                        <td class="amount">
                            ₹<%= money(item.get("revenue")) %>
                        </td>
                    </tr>
                <%  }
                   } %>
                </tbody>
            </table>
        </div>
    </section>

</main>

<script>
const dailyLabels = [
<%
    for (int i = 0; i < daily.size(); i++) {
        Map<String, Object> item = daily.get(i);
        java.sql.Date date = (java.sql.Date) item.get("date");
%>
    "<%= date %>"<%= i < daily.size() - 1 ? "," : "" %>
<%
    }
%>
];

const dailyValues = [
<%
    for (int i = 0; i < daily.size(); i++) {
        Map<String, Object> item = daily.get(i);
%>
    <%= item.get("revenue") == null ? "0" : item.get("revenue") %><%= i < daily.size() - 1 ? "," : "" %>
<%
    }
%>
];

new Chart(document.getElementById("dailyRevenueChart"), {
    type: "line",
    data: {
        labels: dailyLabels,
        datasets: [{
            label: "Collected Revenue (₹)",
            data: dailyValues,
            borderColor: "#F07836",
            backgroundColor: "rgba(240,120,54,.12)",
            fill: true,
            tension: .35,
            pointRadius: 4,
            pointBackgroundColor: "#244C3A"
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: {
                display: true
            }
        },
        scales: {
            y: {
                beginAtZero: true
            }
        }
    }
});
</script>

</body>
</html>
