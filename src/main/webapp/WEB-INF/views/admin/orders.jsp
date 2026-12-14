
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.quickbite.model.Order" %>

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
    if (session.getAttribute("loggedInAdmin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login");
        return;
    }

    String ctx = request.getContextPath();

    List<Order> orders =
        (List<Order>) request.getAttribute("orders");

    String result = request.getParameter("result");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Management | QuickBite</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #FFF8ED;
    color: #292824;
    font-family: 'DM Sans', sans-serif;
}

.orders-container {
    max-width: 1450px;
    margin: 0 auto;
    padding: 40px 35px 70px;
}

.page-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    margin-bottom: 25px;
}

.page-heading h1 {
    font-family: 'Poppins', sans-serif;
    font-size: 30px;
    margin: 0 0 6px;
    color: #244C3A;
}

.page-heading p {
    margin: 0;
    color: #77736B;
}

.back-link {
    text-decoration: none;
    color: #244C3A;
    font-weight: 700;
}

.notice {
    padding: 13px 17px;
    border-radius: 9px;
    margin-bottom: 20px;
    font-weight: 600;
}

.notice.success {
    background: #E4F2E7;
    color: #244C3A;
}

.notice.error {
    background: #FCE7DF;
    color: #B74728;
}

.orders-card {
    background: white;
    border: 1px solid #F0E6D8;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 5px 20px rgba(41,40,36,.05);
}

.table-heading {
    padding: 22px 25px;
    border-bottom: 1px solid #F0E6D8;
}

.table-heading h2 {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    color: #244C3A;
    font-size: 19px;
}

.table-scroll {
    width: 100%;
    overflow-x: auto;
}

table {
    width: 100%;
    min-width: 1100px;
    border-collapse: collapse;
}

th {
    background: #FFF8ED;
    color: #655F54;
    text-align: left;
    padding: 15px;
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: .5px;
}

td {
    padding: 17px 15px;
    border-top: 1px solid #F3EDE4;
    font-size: 13px;
    vertical-align: middle;
}

.order-id {
    color: #244C3A;
    font-weight: 700;
}

.customer-name {
    font-weight: 700;
    margin-bottom: 4px;
}

.muted {
    color: #827D73;
    font-size: 12px;
    line-height: 1.6;
}

.amount {
    color: #244C3A;
    font-weight: 700;
    white-space: nowrap;
}

.status {
    display: inline-block;
    padding: 6px 10px;
    border-radius: 20px;
    background: #F4EEDF;
    color: #66562E;
    font-size: 11px;
    font-weight: 700;
    white-space: nowrap;
}

.status.DELIVERED {
    background: #E4F2E7;
    color: #244C3A;
}

.status.CANCELLED {
    background: #FCE7DF;
    color: #B74728;
}

.status.OUT_FOR_DELIVERY {
    background: #E5EFF9;
    color: #315C86;
}

.status.PREPARING {
    background: #FFF0D8;
    color: #9A641D;
}

.update-form {
    display: flex;
    flex-direction: column;
    gap: 8px;
    min-width: 145px;
}

.update-form select {
    padding: 9px;
    border: 1px solid #E5D9C8;
    border-radius: 7px;
    font-family: inherit;
    background: white;
}

.update-form button {
    padding: 9px;
    border: none;
    border-radius: 7px;
    background: #F07836;
    color: white;
    font-weight: 700;
    cursor: pointer;
}

.update-form button:hover {
    background: #D96327;
}

.empty-state {
    padding: 55px 20px;
    text-align: center;
    color: #77736B;
}

.empty-state h3 {
    color: #244C3A;
    font-family: 'Poppins', sans-serif;
}

@media(max-width: 700px) {
    .orders-container {
        padding: 25px 15px 45px;
    }

    .page-heading h1 {
        font-size: 24px;
    }
}
</style>
</head>

<body>

<jsp:include page="header.jsp" />

<main class="orders-container">

    <div class="page-heading">
        <div>
            <h1>Order Management</h1>
            <p>View customer orders and manage their progress.</p>
        </div>

        <a class="back-link"
           href="<%= ctx %>/admin/dashboard">
            ← Back to Dashboard
        </a>
    </div>

    <% if ("success".equals(result)) { %>
        <div class="notice success">
            Order status updated successfully.
        </div>
    <% } else if ("error".equals(result)) { %>
        <div class="notice error">
            Unable to update order status.
        </div>
    <% } %>

    <section class="orders-card">

        <div class="table-heading">
            <h2>All Customer Orders</h2>
        </div>

        <% if (orders == null || orders.isEmpty()) { %>

            <div class="empty-state">
                <h3>No orders found</h3>
                <p>Customer orders will appear here after they place an order.</p>
            </div>

        <% } else { %>

            <div class="table-scroll">
                <table>
                    <thead>
                        <tr>
                            <th>Order</th>
                            <th>Customer</th>
                            <th>Restaurant</th>
                            <th>Amount</th>
                            <th>Order Status</th>
                            <th>Payment</th>
                            <th>Delivery Address</th>
                            <th>Placed At</th>
                            <th>Update Status</th>
                        </tr>
                    </thead>

                    <tbody>

                    <% for (Order order : orders) {
                        String currentStatus = order.getOrderStatus() == null
                            ? "PLACED" : order.getOrderStatus();
                    %>

                        <tr>
                            <td>
                                <span class="order-id">
                                    #<%= order.getOrderId() %>
                                </span>
                            </td>

                            <td>
                                <div class="customer-name">
                                    <%= esc(order.getCustomerName()) %>
                                </div>
                                <div class="muted">
                                    <%= esc(order.getCustomerEmail()) %>
                                </div>
                                <div class="muted">
                                    <%= esc(order.getCustomerPhone()) %>
                                </div>
                            </td>

                            <td>
                                <%= esc(order.getRestaurantName()) %>
                            </td>

                            <td>
                                <span class="amount">
                                    ₹<%= order.getTotalAmount() %>
                                </span>
                            </td>

                            <td>
                                <span class="status <%= esc(currentStatus) %>">
                                    <%= esc(currentStatus.replace("_", " ")) %>
                                </span>
                            </td>

                            <td>
                                <%= esc(order.getPaymentStatus()) %>
                            </td>

                            <td>
                                <div class="muted">
                                    <%= esc(order.getDeliveryAddressSnapshot()) %>
                                </div>
                            </td>

                            <td>
                                <div class="muted">
                                    <%= order.getPlacedAt() == null
                                        ? "—" : order.getPlacedAt() %>
                                </div>
                            </td>

                            <td>
                                <form class="update-form"
                                      method="post"
                                      action="<%= ctx %>/admin/orders">

                                    <input type="hidden"
                                           name="orderId"
                                           value="<%= order.getOrderId() %>">

                                    <select name="orderStatus" required>
                                        <option value="PLACED"
                                            <%= "PLACED".equals(currentStatus) ? "selected" : "" %>>
                                            Placed
                                        </option>

                                        <option value="CONFIRMED"
                                            <%= "CONFIRMED".equals(currentStatus) ? "selected" : "" %>>
                                            Confirmed
                                        </option>

                                        <option value="PREPARING"
                                            <%= "PREPARING".equals(currentStatus) ? "selected" : "" %>>
                                            Preparing
                                        </option>

                                        <option value="OUT_FOR_DELIVERY"
                                            <%= "OUT_FOR_DELIVERY".equals(currentStatus) ? "selected" : "" %>>
                                            Out for delivery
                                        </option>

                                        <option value="DELIVERED"
                                            <%= "DELIVERED".equals(currentStatus) ? "selected" : "" %>>
                                            Delivered
                                        </option>

                                        <option value="CANCELLED"
                                            <%= "CANCELLED".equals(currentStatus) ? "selected" : "" %>>
                                            Cancelled
                                        </option>
                                    </select>

                                    <button type="submit">
                                        Update
                                    </button>
                                </form>
                            </td>
                        </tr>

                    <% } %>

                    </tbody>
                </table>
            </div>

        <% } %>

    </section>

</main>

</body>
</html>
