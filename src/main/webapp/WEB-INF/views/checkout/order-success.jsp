
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    String successCtx = request.getContextPath();

    Object orderId = request.getAttribute("orderId");

    if (orderId == null) {
        orderId = session.getAttribute("lastOrderId");
    }

    String displayOrderId = orderId == null
            ? "N/A"
            : String.valueOf(orderId);

    String paymentMethod =
            (String) session.getAttribute("lastPaymentMethod");

    String paymentStatus =
            (String) session.getAttribute("lastPaymentStatus");

    if (paymentMethod == null) {
        paymentMethod = "COD";
    }

    if (paymentStatus == null) {
        paymentStatus = "PENDING";
    }

    String displayMethod = "UPI".equalsIgnoreCase(paymentMethod)
            ? "UPI"
            : "Cash on Delivery (COD)";

    String displayStatus;

    if ("PAID".equalsIgnoreCase(paymentStatus)) {
        displayStatus = "Completed";
    } else if ("FAILED".equalsIgnoreCase(paymentStatus)) {
        displayStatus = "Failed";
    } else {
        displayStatus = "Pending";
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Order Confirmed | QuickBite</title>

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

/* SUCCESS PAGE */

.success-page {
    width: 90%;
    max-width: 1200px;
    min-height: 65vh;
    margin: 35px auto;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 30px 0;
}

.success-card {
    width: 100%;
    max-width: 550px;
    padding: 45px 35px;
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    text-align: center;
    box-shadow: 0 8px 28px rgba(41,40,36,0.055);
    animation: appear 0.45s ease;
}

@keyframes appear {

    from {
        opacity: 0;
        transform: translateY(15px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }

}

/* SUCCESS ICON */

.success-icon {
    width: 76px;
    height: 76px;
    margin: 0 auto 25px;
    border-radius: 50%;
    background: #244C3A;
    color: #FFFFFF;
    font-size: 40px;
    line-height: 76px;
    font-weight: 800;
    box-shadow: 0 6px 18px rgba(36,76,58,0.15);
}

/* TEXT */

.eyebrow {
    color: #F07836;
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 12px;
}

.success-card h1 {
    color: #244C3A;
    font-size: 28px;
    font-weight: 800;
    margin-bottom: 15px;
    letter-spacing: -0.7px;
}

.message {
    color: #77736B;
    line-height: 1.8;
    margin-bottom: 25px;
    font-size: 14px;
}

/* ORDER NUMBER */

.order-number {
    padding: 20px;
    background: #FFF8ED;
    border: 1px solid #EFE4D5;
    border-radius: 9px;
    margin-bottom: 25px;
}

.order-number span {
    display: block;
    color: #888176;
    margin-bottom: 8px;
    font-size: 13px;
    font-weight: 600;
}

.order-number strong {
    color: #F07836;
    font-size: 25px;
    font-weight: 800;
    overflow-wrap: anywhere;
}

/* PAYMENT */

.payment {
    color: #77736B;
    margin-bottom: 27px;
    line-height: 1.9;
    font-size: 14px;
}

.payment strong {
    color: #244C3A;
    font-weight: 800;
}

/* BUTTONS */

.home-button {
    display: inline-block;
    padding: 14px 27px;
    background: #F07836;
    color: #FFFFFF;
    text-decoration: none;
    border-radius: 7px;
    font-weight: 800;
    font-size: 13px;
    transition: 0.25s ease;
}

.home-button:hover {
    background: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(240,120,54,0.18);
}

.orders-link {
    display: block;
    margin-top: 20px;
    color: #244C3A;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
    transition: color 0.2s;
}

.orders-link:hover {
    color: #F07836;
}

/* RESPONSIVE */

@media (max-width: 500px) {

    .success-page {
        width: 94%;
        margin: 20px auto;
    }

    .success-card {
        padding: 35px 20px;
    }

    .success-card h1 {
        font-size: 23px;
    }

}

@media (prefers-reduced-motion: reduce) {

    *, *::before, *::after {
        animation: none !important;
        transition: none !important;
    }

}

</style>

</head>

<body>

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<main class="success-page">

    <section class="success-card">

        <div class="success-icon">&#10003;</div>

        <div class="eyebrow">
            Thank You For Ordering
        </div>

        <h1>Order Placed Successfully!</h1>

        <p class="message">
            Thank you for ordering with QuickBite.
            Your order has been received and is waiting
            for restaurant confirmation.
        </p>

        <div class="order-number">

            <span>Your Order Number</span>

            <strong>#<%= displayOrderId %></strong>

        </div>

        <p class="payment">

            Payment Method:
            <strong><%= displayMethod %></strong>

            <br>

            Payment Status:
            <strong><%= displayStatus %></strong>

        </p>

        <a href="<%= successCtx %>/restaurants"
           class="home-button">

            Continue Shopping

        </a>

        <a href="<%= successCtx %>/my-orders"
           class="orders-link">

            View My Orders →

        </a>

    </section>

</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

</body>
</html>
