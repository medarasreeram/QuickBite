
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.quickbite.model.Order" %>

<%!
    private String esc(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }

    private String formatStatus(String value) {
        if (value == null || value.trim().isEmpty()) {
            return "Not available";
        }
        return value.replace("_", " ").trim();
    }

    private String statusClass(String value) {
        if (value == null) return "status-default";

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
    List<Order> myOrdersList =
        (List<Order>) request.getAttribute("orders");

    SimpleDateFormat myOrdersDateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");

    String myOrdersCtx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Orders | QuickBite</title>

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
    font-family: 'DM Sans', sans-serif;
    background: #FFF8ED;
    color: #292824;
    min-height: 100vh;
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

.hero-eyebrow {
    color: #E8B95D;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 15px;
}

.hero-content h1 {
    max-width: 650px;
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

/* ORDERS */

.container {
    width: 90%;
    max-width: 1100px;
    margin: 50px auto 70px;
}

.heading {
    margin-bottom: 35px;
}

.heading h2 {
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -1px;
    margin-bottom: 8px;
    color: #244C3A;
}

.heading p {
    color: #77736B;
    font-size: 14px;
}

/* ORDER CARD */

.order-card {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 25px;
    margin-bottom: 22px;
    transition: 0.25s ease;
    box-shadow: 0 5px 18px rgba(41,40,36,0.035);
}

.order-card:hover {
    border-color: #E8B95D;
    box-shadow: 0 9px 28px rgba(41,40,36,0.075);
    transform: translateY(-2px);
}

.order-top {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 20px;
    flex-wrap: wrap;
    border-bottom: 1px solid #EFE4D5;
    padding-bottom: 18px;
    margin-bottom: 20px;
}

.order-number {
    color: #F07836;
    font-size: 13px;
    font-weight: 800;
    margin-bottom: 7px;
}

.restaurant {
    font-size: 21px;
    font-weight: 800;
    color: #244C3A;
    overflow-wrap: anywhere;
}

.order-date {
    color: #928B80;
    font-size: 12px;
    margin-top: 7px;
}

/* STATUS */

.status {
    padding: 8px 15px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 800;
    height: fit-content;
    text-align: center;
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

.status-default {
    background: #F2EFE9;
    color: #6F685E;
    border-color: #E5DCCE;
}

/* ORDER INFORMATION */

.details {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 20px;
}

.detail-label {
    color: #928B80;
    font-size: 12px;
    margin-bottom: 7px;
}

.detail-value {
    font-size: 15px;
    font-weight: 700;
    color: #292824;
    overflow-wrap: anywhere;
}

.amount {
    color: #F07836;
    font-size: 20px;
}

/* PAYMENT */

.payment {
    margin-top: 22px;
    padding-top: 17px;
    border-top: 1px solid #EFE4D5;
    display: flex;
    justify-content: space-between;
    gap: 15px;
    flex-wrap: wrap;
    font-size: 13px;
    color: #77736B;
}

.payment strong {
    color: #244C3A;
    font-weight: 800;
}

/* ACTION */

.order-actions {
    margin-top: 22px;
    padding-top: 18px;
    border-top: 1px solid #EFE4D5;
    display: flex;
    justify-content: flex-end;
}

.view-details-btn {
    display: inline-block;
    background: #F07836;
    color: #FFFFFF;
    text-decoration: none;
    padding: 12px 23px;
    border-radius: 7px;
    font-weight: 800;
    font-size: 12px;
    letter-spacing: 0.4px;
    transition: 0.25s ease;
}

.view-details-btn:hover {
    background: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(240,120,54,0.18);
}

/* EMPTY ORDERS */

.empty {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 65px 20px;
    text-align: center;
    box-shadow: 0 5px 18px rgba(41,40,36,0.035);
}

.empty-icon {
    font-size: 45px;
    margin-bottom: 15px;
}

.empty h2 {
    margin-bottom: 12px;
    color: #244C3A;
    font-size: 24px;
    font-weight: 800;
}

.empty p {
    color: #888176;
    margin-bottom: 25px;
    font-size: 14px;
}

.gold-btn {
    display: inline-block;
    background: #F07836;
    color: #FFFFFF;
    text-decoration: none;
    padding: 12px 25px;
    border-radius: 7px;
    font-weight: 800;
    font-size: 13px;
    transition: 0.25s ease;
}

.gold-btn:hover {
    background: #D96122;
    transform: translateY(-2px);
}

/* RESPONSIVE */

@media(max-width: 650px) {
    .container {
        width: 92%;
        margin: 35px auto;
    }

    .heading h2 {
        font-size: 27px;
    }

    .details {
        grid-template-columns: 1fr 1fr;
    }

    .order-card {
        padding: 18px;
    }

    .view-details-btn {
        width: 100%;
        text-align: center;
    }

    .order-actions {
        justify-content: stretch;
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
}

@media(max-width: 400px) {
    .details {
        grid-template-columns: 1fr;
    }

    .restaurant {
        font-size: 18px;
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
        <div class="hero-eyebrow">Your QuickBite account</div>

        <h1>
            Every Order.<br>
            <span>Every Delicious Moment.</span>
        </h1>

        <p>
            Keep track of your food orders, check their status
            and revisit your previous purchases.
        </p>
    </div>

    <div class="hero-dots" aria-hidden="true">
        <span class="hero-dot active"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
    </div>

</section>

<main class="container">

    <div class="heading">
        <h2>My Orders</h2>
        <p>Track your orders and view your previous purchases.</p>
    </div>

    <% if (myOrdersList != null && !myOrdersList.isEmpty()) { %>

        <% for (Order order : myOrdersList) { %>

            <article class="order-card">

                <div class="order-top">

                    <div>
                        <div class="order-number">
                            ORDER #<%= order.getOrderId() %>
                        </div>

                        <div class="restaurant">
                            <%= esc(order.getRestaurantName()) %>
                        </div>

                        <div class="order-date">
                            <% if (order.getPlacedAt() != null) { %>
                                <%= myOrdersDateFormat.format(order.getPlacedAt()) %>
                            <% } else { %>
                                Date unavailable
                            <% } %>
                        </div>
                    </div>

                    <div class="status <%= statusClass(order.getOrderStatus()) %>">
                        <%= esc(formatStatus(order.getOrderStatus())) %>
                    </div>

                </div>

                <div class="details">

                    <div>
                        <div class="detail-label">Order Total</div>
                        <div class="detail-value amount">
                            ₹<%= order.getTotalAmount() %>
                        </div>
                    </div>

                    <div>
                        <div class="detail-label">Payment Method</div>
                        <div class="detail-value">
                            <%= esc(order.getPaymentMethod() != null
                                ? order.getPaymentMethod()
                                : "Not available") %>
                        </div>
                    </div>

                    <div>
                        <div class="detail-label">Delivery Status</div>
                        <div class="detail-value">
                            <%= esc(formatStatus(order.getDeliveryStatus())) %>
                        </div>
                    </div>

                </div>

                <div class="payment">

                    <span>
                        Payment Status:
                        <strong>
                            <%= esc(order.getPaymentStatus() != null
                                ? order.getPaymentStatus()
                                : "Not available") %>
                        </strong>
                    </span>

                    <span>
                        Subtotal:
                        <strong>
                            ₹<%= order.getSubtotal() %>
                        </strong>
                    </span>

                </div>

                <div class="order-actions">

                    <a class="view-details-btn"
                       href="<%= myOrdersCtx %>/order-details?orderId=<%= order.getOrderId() %>">
                        VIEW DETAILS →
                    </a>

                </div>

            </article>

        <% } %>

    <% } else { %>

        <div class="empty">

            <div class="empty-icon">📦</div>

            <h2>No Orders Yet</h2>

            <p>Your delicious food journey starts here.</p>

            <a class="gold-btn"
               href="<%= myOrdersCtx %>/restaurants">
                EXPLORE RESTAURANTS
            </a>

        </div>

    <% } %>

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
