
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.quickbite.model.Order" %>
<%@ page import="com.quickbite.model.OrderItem" %>

<%!
private String escapeOrderDetailsHtml(String value) {
    if (value == null) return "";

    return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
}

private String formatOrderStatus(String value) {
    if (value == null || value.trim().isEmpty()) {
        return "Not available";
    }
    return value.replace("_", " ").trim();
}

private String orderStatusClass(String value) {
    if (value == null) return "status-pending";

    String status = value.trim().toUpperCase();

    if (status.equals("DELIVERED") || status.equals("COMPLETED")
            || status.equals("PAID")) {
        return "status-success";
    }

    if (status.equals("CANCELLED") || status.equals("FAILED")
            || status.equals("REJECTED")) {
        return "status-danger";
    }

    return "status-pending";
}
%>

<%
Order orderDetails =
    (Order) request.getAttribute("order");

List<OrderItem> orderItemsList =
    (List<OrderItem>) request.getAttribute("orderItems");

String orderDetailsCtx = request.getContextPath();

SimpleDateFormat orderDetailsDateFormat =
    new SimpleDateFormat("dd MMM yyyy, hh:mm a");

String placedDate = orderDetails != null && orderDetails.getPlacedAt() != null
    ? orderDetailsDateFormat.format(orderDetails.getPlacedAt())
    : "Not available";

String orderStatus = orderDetails != null && orderDetails.getOrderStatus() != null
    ? orderDetails.getOrderStatus()
    : "UNKNOWN";

String paymentStatus = orderDetails != null && orderDetails.getPaymentStatus() != null
    ? orderDetails.getPaymentStatus()
    : "UNKNOWN";

String deliveryStatus = orderDetails != null && orderDetails.getDeliveryStatus() != null
    ? orderDetails.getDeliveryStatus()
    : "UNKNOWN";

String paymentMethod = orderDetails != null && orderDetails.getPaymentMethod() != null
    ? orderDetails.getPaymentMethod()
    : "Not available";

String restaurantName = orderDetails != null && orderDetails.getRestaurantName() != null
    ? orderDetails.getRestaurantName()
    : "Restaurant";

String addressSnapshot = orderDetails != null
    ? orderDetails.getDeliveryAddressSnapshot()
    : "";
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Order Details | QuickBite</title>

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
    background: #FFF8ED;
    color: #292824;
    font-family: 'DM Sans', sans-serif;
    min-height: 100vh;
}

a {
    color: inherit;
    text-decoration: none;
}

/* HERO */

.hero {
    position: relative;
    min-height: 390px;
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
    background: linear-gradient(
        90deg,
        rgba(20,38,29,0.88),
        rgba(20,38,29,0.65)
    );
}

/* HERO CONTENT */

.hero-content {
    position: relative;
    z-index: 1;
    max-width: 1250px;
    margin: auto;
    padding: 65px 6% 85px;
}

.eyebrow {
    color: #E8B95D;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 15px;
}

.hero-content h1 {
    max-width: 700px;
    color: #FFF8ED;
    font-size: clamp(38px, 5vw, 57px);
    line-height: 1.12;
    letter-spacing: -1.5px;
    font-weight: 800;
}

.hero-content h1 span {
    color: #F07836;
}

.hero-content p {
    max-width: 550px;
    margin-top: 17px;
    color: rgba(255,248,237,0.88);
    font-size: 15px;
    line-height: 1.8;
}

.hero-dots {
    position: absolute;
    z-index: 2;
    bottom: 22px;
    left: 50%;
    display: flex;
    gap: 9px;
    transform: translateX(-50%);
}

.hero-dot {
    width: 8px;
    height: 8px;
    border-radius: 20px;
    background: rgba(255,248,237,0.5);
    transition: 0.3s;
}

.hero-dot.active {
    width: 25px;
    background: #F07836;
}

/* MAIN CONTENT */

.order-details-container {
    width: 90%;
    max-width: 1050px;
    margin: 45px auto 70px;
}

.section-heading {
    margin-bottom: 25px;
}

.section-heading h2 {
    color: #244C3A;
    font-size: 29px;
    font-weight: 800;
    letter-spacing: -0.8px;
}

.section-heading p {
    color: #77736B;
    font-size: 14px;
    margin-top: 8px;
}

/* ORDER SUMMARY */

.order-summary {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 30px;
    margin-bottom: 25px;
    box-shadow: 0 5px 18px rgba(41,40,36,0.035);
}

.summary-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 20px;
    flex-wrap: wrap;
    padding-bottom: 25px;
    border-bottom: 1px solid #EFE4D5;
}

.order-number {
    color: #928B80;
    font-size: 12px;
    font-weight: 700;
    margin-bottom: 8px;
}

.order-number strong {
    color: #F07836;
    font-size: 19px;
}

.restaurant-name {
    color: #244C3A;
    font-size: 24px;
    font-weight: 800;
    overflow-wrap: anywhere;
}

.placed-date {
    color: #928B80;
    font-size: 12px;
    margin-top: 9px;
}

.status-badge {
    display: inline-block;
    padding: 9px 15px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 800;
    border: 1px solid transparent;
}

.status-success {
    background: #EAF5EC;
    color: #28663C;
    border-color: #C9E4CF;
}

.status-danger {
    background: #FFF0ED;
    color: #A83F35;
    border-color: #F1C7C0;
}

.status-pending {
    background: #FFF2E8;
    color: #C95E24;
    border-color: #F4D1BA;
}

/* STATUS GRID */

.status-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 15px;
    padding-top: 25px;
}

.status-card {
    background: #FFFCF7;
    padding: 20px;
    border: 1px solid #EFE4D5;
    border-radius: 9px;
}

.status-card label {
    display: block;
    color: #928B80;
    font-size: 11px;
    font-weight: 700;
    margin-bottom: 12px;
}

.status-card strong {
    color: #244C3A;
    font-size: 13px;
    overflow-wrap: anywhere;
}

/* CONTENT GRID */

.details-grid {
    display: grid;
    grid-template-columns: 1.5fr 1fr;
    gap: 25px;
    margin-bottom: 25px;
}

.panel {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 28px;
    box-shadow: 0 5px 18px rgba(41,40,36,0.035);
}

.panel-title {
    color: #244C3A;
    font-size: 21px;
    font-weight: 800;
    margin-bottom: 20px;
}

.panel-title span {
    color: #F07836;
}

/* FOOD ITEMS */

.food-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    padding: 18px 0;
    border-bottom: 1px solid #EFE4D5;
}

.food-item:last-child {
    border-bottom: none;
}

.food-name {
    color: #244C3A;
    font-size: 14px;
    font-weight: 700;
    overflow-wrap: anywhere;
}

.food-quantity {
    color: #928B80;
    font-size: 12px;
    margin-top: 7px;
}

.food-price {
    color: #F07836;
    font-size: 14px;
    font-weight: 800;
    white-space: nowrap;
}

.empty-items {
    color: #928B80;
    font-size: 13px;
    padding: 15px 0;
}

/* BILL */

.bill-row {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    color: #77736B;
    font-size: 13px;
    padding: 13px 0;
    border-bottom: 1px solid #EFE4D5;
}

.bill-row strong {
    color: #292824;
    font-weight: 700;
    white-space: nowrap;
}

.bill-total {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    padding-top: 22px;
    margin-top: 10px;
    color: #244C3A;
    font-size: 14px;
    font-weight: 800;
}

.bill-total span {
    color: #F07836;
    font-size: 21px;
    white-space: nowrap;
}

/* ADDRESS */

.address-panel {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 28px;
    margin-bottom: 30px;
    box-shadow: 0 5px 18px rgba(41,40,36,0.035);
}

.address-content {
    color: #77736B;
    font-size: 14px;
    line-height: 1.9;
    white-space: pre-line;
    overflow-wrap: anywhere;
}

/* BUTTON */

.button-row {
    display: flex;
    justify-content: center;
    margin: 35px 0 65px;
}

.orange-button {
    display: inline-block;
    background: #F07836;
    color: #FFFFFF;
    padding: 14px 28px;
    border-radius: 7px;
    font-size: 12px;
    letter-spacing: 0.5px;
    font-weight: 800;
    transition: 0.25s ease;
}

.orange-button:hover {
    background: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(240,120,54,0.18);
}

/* NOT FOUND */

.order-not-found {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 40px 25px;
    text-align: center;
    color: #77736B;
}

.order-not-found h2 {
    color: #244C3A;
    font-size: 24px;
}

.order-not-found p {
    margin-top: 12px;
    font-size: 14px;
}

/* RESPONSIVE */

@media(max-width: 750px) {
    .details-grid {
        grid-template-columns: 1fr;
    }

    .status-grid {
        grid-template-columns: 1fr;
    }

    .order-summary,
    .panel,
    .address-panel {
        padding: 22px;
    }

    .order-details-container {
        width: 92%;
    }
}

@media(max-width: 600px) {
    .hero {
        min-height: 340px;
    }

    .hero-content {
        padding: 55px 6% 70px;
    }

    .hero-content h1 {
        font-size: 36px;
    }

    .hero-content p {
        font-size: 13px;
    }

    .order-details-container {
        margin-top: 30px;
    }

    .restaurant-name {
        font-size: 21px;
    }
}

@media(max-width: 450px) {
    .food-item {
        align-items: flex-start;
    }

    .food-price {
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

<!-- SHARED QUICKBITE HEADER -->
<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<!-- HERO -->
<section class="hero">

    <div class="hero-slides" aria-hidden="true">
        <div class="hero-slide slide-one active"></div>
        <div class="hero-slide slide-two"></div>
        <div class="hero-slide slide-three"></div>
        <div class="hero-slide slide-four"></div>
    </div>

    <div class="hero-overlay"></div>

    <div class="hero-content">
        <div class="eyebrow">YOUR QUICKBITE ACCOUNT</div>

        <h1>
            Your Order.<br>
            <span>Every Detail Matters.</span>
        </h1>

        <p>
            View your ordered items, payment information,
            delivery address and complete order summary.
        </p>
    </div>

    <div class="hero-dots" aria-hidden="true">
        <span class="hero-dot active"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
    </div>

</section>

<main class="order-details-container">

    <div class="section-heading">
        <h2>Order Details</h2>
        <p>Everything about your QuickBite order, in one place.</p>
    </div>

    <% if (orderDetails != null) { %>

    <section class="order-summary">

        <div class="summary-top">

            <div>
                <div class="order-number">
                    ORDER NUMBER:
                    <strong>#<%= orderDetails.getOrderId() %></strong>
                </div>

                <h2 class="restaurant-name">
                    <%= escapeOrderDetailsHtml(restaurantName) %>
                </h2>

                <div class="placed-date">
                    Placed on <%= escapeOrderDetailsHtml(placedDate) %>
                </div>
            </div>

            <div>
                <span class="status-badge <%= orderStatusClass(orderStatus) %>">
                    <%= escapeOrderDetailsHtml(formatOrderStatus(orderStatus)) %>
                </span>
            </div>

        </div>

        <div class="status-grid">

            <div class="status-card">
                <label>Order Status</label>
                <strong>
                    <%= escapeOrderDetailsHtml(formatOrderStatus(orderStatus)) %>
                </strong>
            </div>

            <div class="status-card">
                <label>Payment Status</label>
                <strong>
                    <%= escapeOrderDetailsHtml(formatOrderStatus(paymentStatus)) %>
                </strong>
            </div>

            <div class="status-card">
                <label>Delivery Status</label>
                <strong>
                    <%= escapeOrderDetailsHtml(formatOrderStatus(deliveryStatus)) %>
                </strong>
            </div>

        </div>

    </section>

    <div class="details-grid">

        <section class="panel">

            <h2 class="panel-title">
                Ordered <span>Items</span>
            </h2>

            <% if (orderItemsList != null && !orderItemsList.isEmpty()) { %>

                <% for (OrderItem item : orderItemsList) { %>

                    <div class="food-item">

                        <div>
                            <div class="food-name">
                                <%= escapeOrderDetailsHtml(item.getFoodName()) %>
                            </div>

                            <div class="food-quantity">
                                Quantity: <%= item.getQuantity() %>
                                × ₹<%= item.getUnitPrice() %>
                            </div>
                        </div>

                        <div class="food-price">
                            ₹<%= item.getLineTotal() %>
                        </div>

                    </div>

                <% } %>

            <% } else { %>

                <p class="empty-items">
                    No food items found for this order.
                </p>

            <% } %>

        </section>

        <section class="panel">

            <h2 class="panel-title">
                Bill <span>Summary</span>
            </h2>

            <div class="bill-row">
                <span>Subtotal</span>
                <strong>₹<%= orderDetails.getSubtotal() %></strong>
            </div>

            <div class="bill-row">
                <span>Delivery Fee</span>
                <strong>₹<%= orderDetails.getDeliveryFee() %></strong>
            </div>

            <div class="bill-row">
                <span>Tax</span>
                <strong>₹<%= orderDetails.getTaxAmount() %></strong>
            </div>

            <div class="bill-row">
                <span>Discount</span>
                <strong>- ₹<%= orderDetails.getDiscountAmount() %></strong>
            </div>

            <div class="bill-total">
                <strong>Total Amount</strong>
                <span>₹<%= orderDetails.getTotalAmount() %></span>
            </div>

            <div class="bill-row" style="margin-top:20px;">
                <span>Payment Method</span>
                <strong>
                    <%= escapeOrderDetailsHtml(paymentMethod) %>
                </strong>
            </div>

        </section>

    </div>

    <section class="address-panel">

        <h2 class="panel-title">
            Delivery <span>Address</span>
        </h2>

        <div class="address-content"><%= escapeOrderDetailsHtml(addressSnapshot) %></div>

    </section>

    <% } else { %>

        <div class="order-not-found">
            <h2>Order Not Found</h2>
            <p>
                We couldn't find the requested order details.
            </p>
        </div>

    <% } %>

    <div class="button-row">
        <a href="<%= orderDetailsCtx %>/my-orders" class="orange-button">
            ← BACK TO MY ORDERS
        </a>
    </div>

</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

<script>
(function () {
    const slides = document.querySelectorAll(".hero-slide");
    const dots = document.querySelectorAll(".hero-dot");

    if (slides.length !== dots.length || slides.length === 0) {
        return;
    }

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
