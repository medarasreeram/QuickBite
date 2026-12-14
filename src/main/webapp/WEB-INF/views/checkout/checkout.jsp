
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="com.quickbite.model.Cart" %>
<%@ page import="com.quickbite.model.CartItem" %>

<%!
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
    Cart checkoutCart = (Cart) session.getAttribute("cart");
    String checkoutCtx = request.getContextPath();
    String fallbackImage = checkoutCtx + "/assets/images/food-placeholder.png";

    if (checkoutCart == null || checkoutCart.getItems() == null
            || checkoutCart.getItems().isEmpty()) {
        response.sendRedirect(checkoutCtx + "/cart");
        return;
    }

    String errorMessage = (String) request.getAttribute("errorMessage");

    String fullName = request.getParameter("fullName");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String landmark = request.getParameter("landmark");

    String selectedPayment = request.getParameter("paymentMethod");

    if (!"UPI".equalsIgnoreCase(selectedPayment)) {
        selectedPayment = "COD";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout | QuickBite</title>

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
    min-height: 100vh;
    background: #FFF8ED;
    color: #292824;
    font-family: 'DM Sans', Arial, sans-serif;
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

.hero-heading {
    position: relative;
    z-index: 1;
    max-width: 1250px;
    margin: auto;
    padding: 65px 6% 85px;
}

.hero-eyebrow {
    margin-bottom: 15px;
    color: #E8B95D;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
}

.hero-heading h1 {
    max-width: 650px;
    color: #FFF8ED;
    font-size: clamp(38px, 5vw, 57px);
    line-height: 1.12;
    letter-spacing: -1.5px;
    font-weight: 800;
}

.hero-heading h1 span {
    color: #F07836;
}

.hero-heading p {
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

/* CHECKOUT */

.checkout-container {
    width: 90%;
    max-width: 1200px;
    margin: 45px auto 70px;
}

.page-heading {
    margin-bottom: 28px;
}

.page-heading h2 {
    color: #244C3A;
    font-size: 30px;
    font-weight: 800;
    letter-spacing: -0.8px;
    margin-bottom: 8px;
}

.page-heading p {
    color: #77736B;
    font-size: 14px;
}

.checkout-layout {
    display: grid;
    grid-template-columns: minmax(0, 1.2fr) minmax(300px, 0.8fr);
    gap: 25px;
    align-items: start;
}

.section {
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    padding: 28px;
    margin-bottom: 20px;
    box-shadow: 0 7px 22px rgba(41,40,36,0.045);
}

.section h2 {
    color: #244C3A;
    font-size: 21px;
    font-weight: 800;
    margin-bottom: 22px;
}

label.field-label {
    display: block;
    margin: 17px 0 8px;
    color: #244C3A;
    font-size: 13px;
    font-weight: 700;
}

input[type="text"],
input[type="tel"],
textarea {
    width: 100%;
    padding: 13px 14px;
    background: #FFFCF7;
    color: #292824;
    border: 1px solid #E5DCCE;
    border-radius: 8px;
    font-family: inherit;
    font-size: 14px;
    outline: none;
    transition: border-color 0.2s, box-shadow 0.2s;
}

input:focus,
textarea:focus {
    border-color: #F07836;
    box-shadow: 0 0 0 3px rgba(240,120,54,0.10);
    background: #FFFFFF;
}

input::placeholder,
textarea::placeholder {
    color: #A49D91;
}

textarea {
    resize: vertical;
    min-height: 110px;
}

.error {
    background: #FFF0ED;
    color: #A83F35;
    border: 1px solid #F1C7C0;
    padding: 14px 17px;
    border-radius: 9px;
    margin-bottom: 22px;
    font-size: 14px;
    line-height: 1.6;
}

/* PAYMENT METHODS */

.payment-method {
    margin-top: 28px;
}

.payment-method h3 {
    color: #244C3A;
    font-size: 18px;
    font-weight: 800;
    margin-bottom: 15px;
}

.payment-option {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 16px;
    margin: 0 0 12px;
    background: #FFF8ED;
    border: 1px solid #E8B95D;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.2s ease;
}

.payment-option:hover {
    border-color: #F07836;
    transform: translateY(-1px);
}

.payment-option.selected {
    border: 2px solid #F07836;
    background: #FFF5E9;
    box-shadow: 0 4px 14px rgba(240,120,54,0.09);
}

.payment-option input[type="radio"] {
    width: 18px;
    height: 18px;
    padding: 0;
    accent-color: #F07836;
    flex-shrink: 0;
    cursor: pointer;
}

.payment-icon {
    font-size: 25px;
    flex-shrink: 0;
}

.payment-details {
    flex: 1;
}

.payment-details strong,
.payment-details small {
    display: block;
}

.payment-details strong {
    color: #244C3A;
    font-size: 14px;
}

.payment-details small {
    color: #77736B;
    font-size: 12px;
    margin-top: 5px;
    line-height: 1.5;
}

.payment-selected {
    color: #244C3A;
    font-size: 10px;
    font-weight: 800;
    background: #E7F1E9;
    padding: 6px 9px;
    border-radius: 20px;
    white-space: nowrap;
}

.payment-note {
    margin-top: 5px;
    color: #77736B;
    font-size: 12px;
    line-height: 1.7;
    background: #F8F6F1;
    padding: 12px;
    border-radius: 8px;
}

/* ORDER SUMMARY */

.order-summary {
    position: sticky;
    top: 25px;
}

.order-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 14px;
    padding: 16px 0;
    border-bottom: 1px solid #EFE4D5;
}

.item-details {
    display: flex;
    align-items: center;
    gap: 13px;
    min-width: 0;
}

.food-image {
    width: 65px;
    height: 65px;
    border-radius: 9px;
    object-fit: cover;
    background: #F1E9DD;
    flex-shrink: 0;
}

.food-info {
    min-width: 0;
}

.food-info strong {
    display: block;
    color: #244C3A;
    font-size: 14px;
    margin-bottom: 7px;
    overflow-wrap: anywhere;
}

.food-info p {
    color: #888176;
    font-size: 13px;
}

.amount {
    color: #F07836;
    font-weight: 800;
    white-space: nowrap;
    font-size: 14px;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    margin-top: 19px;
    color: #77736B;
    font-size: 14px;
}

.summary-row span:last-child {
    color: #292824;
    font-weight: 700;
}

.total {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-top: 22px;
    padding-top: 20px;
    border-top: 1px solid #E9DFD0;
    font-size: 20px;
    font-weight: 800;
    color: #244C3A;
}

.total span:last-child {
    color: #F07836;
    white-space: nowrap;
}

.place-order {
    width: 100%;
    margin-top: 25px;
    padding: 15px;
    background: #F07836;
    color: #FFFFFF;
    border: 1px solid #F07836;
    border-radius: 8px;
    font-family: inherit;
    font-size: 14px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.25s ease;
}

.place-order:hover {
    background: #D96122;
    border-color: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(240,120,54,0.20);
}

.back-link {
    display: inline-block;
    margin-top: 5px;
    color: #244C3A;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
    transition: color 0.2s;
}

.back-link:hover {
    color: #F07836;
}

.secure-note {
    margin-top: 18px;
    color: #999187;
    font-size: 12px;
    line-height: 1.7;
    text-align: center;
}

/* RESPONSIVE */

@media(max-width: 800px) {
    .checkout-layout {
        grid-template-columns: 1fr;
    }

    .order-summary {
        position: static;
    }
}

@media(max-width: 600px) {
    .hero {
        min-height: 340px;
    }

    .hero-heading {
        padding: 55px 6% 70px;
    }

    .hero-heading h1 {
        font-size: 36px;
    }

    .hero-heading p {
        font-size: 13px;
    }

    .checkout-container {
        width: 94%;
        margin: 30px auto;
    }

    .section {
        padding: 20px;
    }

    .page-heading h2 {
        font-size: 26px;
    }

    .food-image {
        width: 55px;
        height: 55px;
    }

    .payment-option {
        gap: 9px;
        padding: 12px;
    }

    .payment-selected {
        font-size: 9px;
    }
}

@media(prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation: none !important;
        transition: none !important;
    }
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<section class="hero">

    <div class="hero-slides" aria-hidden="true">
        <div class="hero-slide slide-one active"></div>
        <div class="hero-slide slide-two"></div>
        <div class="hero-slide slide-three"></div>
        <div class="hero-slide slide-four"></div>
    </div>

    <div class="hero-overlay"></div>

    <div class="hero-heading">
        <div class="hero-eyebrow">Bengaluru's food destination</div>

        <h1>
            Almost There.<br>
            <span>Enjoy Every Bite.</span>
        </h1>

        <p>
            Complete your delivery details and get your favourite food
            one step closer.
        </p>
    </div>

    <div class="hero-dots" aria-hidden="true">
        <span class="hero-dot active"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
        <span class="hero-dot"></span>
    </div>

</section>

<main class="checkout-container">

    <div class="page-heading">
        <h2>Complete Your Order</h2>
        <p>Enter your delivery details and review your order.</p>
    </div>

    <% if (errorMessage != null && !errorMessage.trim().isEmpty()) { %>
        <div class="error" role="alert">
            <%= esc(errorMessage) %>
        </div>
    <% } %>

    <div class="checkout-layout">

        <section class="section">

            <h2>Delivery Address</h2>

            <form action="<%= checkoutCtx %>/checkout" method="post">

                <label class="field-label" for="fullName">Full Name</label>
                <input
                    type="text"
                    id="fullName"
                    name="fullName"
                    maxlength="100"
                    autocomplete="name"
                    value="<%= esc(fullName) %>"
                    placeholder="Enter your full name"
                    required>

                <label class="field-label" for="phone">Phone Number</label>
                <input
                    type="tel"
                    id="phone"
                    name="phone"
                    pattern="[0-9]{10}"
                    minlength="10"
                    maxlength="10"
                    inputmode="numeric"
                    autocomplete="tel-national"
                    value="<%= esc(phone) %>"
                    placeholder="10-digit mobile number"
                    required>

                <label class="field-label" for="address">Full Address</label>
                <textarea
                    id="address"
                    name="address"
                    maxlength="500"
                    autocomplete="street-address"
                    placeholder="House number, street, area, city, PIN code"
                    required><%= esc(address) %></textarea>

                <label class="field-label" for="landmark">Landmark (Optional)</label>
                <input
                    type="text"
                    id="landmark"
                    name="landmark"
                    maxlength="150"
                    value="<%= esc(landmark) %>"
                    placeholder="Nearby landmark">

                <div class="payment-method">

                    <h3>Choose Payment Method</h3>

                    <label class="payment-option <%= "COD".equals(selectedPayment) ? "selected" : "" %>"
                           for="codPayment">

                        <input
                            type="radio"
                            id="codPayment"
                            name="paymentMethod"
                            value="COD"
                            <%= "COD".equals(selectedPayment) ? "checked" : "" %>
                            required>

                        <span class="payment-icon">💵</span>

                        <span class="payment-details">
                            <strong>Cash on Delivery</strong>
                            <small>
                                Pay cash when your order is delivered.
                            </small>
                        </span>

                        <span class="payment-selected"
                              <%= "COD".equals(selectedPayment) ? "" : "hidden" %>>
                            SELECTED
                        </span>

                    </label>

                    <label class="payment-option <%= "UPI".equals(selectedPayment) ? "selected" : "" %>"
                           for="upiPayment">

                        <input
                            type="radio"
                            id="upiPayment"
                            name="paymentMethod"
                            value="UPI"
                            <%= "UPI".equals(selectedPayment) ? "checked" : "" %>>

                        <span class="payment-icon">📱</span>

                        <span class="payment-details">
                            <strong>UPI Payment (Demo)</strong>
                            <small>
                                Google Pay, PhonePe, Paytm
                            </small>
                            <small>
                                Simulated payment. No actual money will be transferred.
                            </small>
                        </span>

                        <span class="payment-selected"
                              <%= "UPI".equals(selectedPayment) ? "" : "hidden" %>>
                            SELECTED
                        </span>

                    </label>

                   

                </div>

                <button type="submit" class="place-order">
                    PLACE ORDER →
                </button>

            </form>

        </section>

        <aside class="section order-summary">

            <h2>Order Summary</h2>

            <% for (CartItem item : checkoutCart.getItems()) {

                String imageUrl = item.getImageUrl();

                if (imageUrl == null || imageUrl.trim().isEmpty()) {
                    imageUrl = fallbackImage;
                } else if (!imageUrl.startsWith("http://")
                        && !imageUrl.startsWith("https://")) {
                    imageUrl = checkoutCtx + "/" +
                            imageUrl.replaceFirst("^/+", "");
                }

                String safeImageUrl = esc(imageUrl);
                String safeFoodName = esc(item.getFoodName());
            %>

                <div class="order-item">

                    <div class="item-details">

                        <img
                            class="food-image"
                            src="<%= safeImageUrl %>"
                            alt="<%= safeFoodName %>"
                            onerror="this.onerror=null;this.src='<%= fallbackImage %>';"
                        >

                        <div class="food-info">
                            <strong><%= safeFoodName %></strong>
                            <p>
                                ₹<%= item.getPrice() %> ×
                                <%= item.getQuantity() %>
                            </p>
                        </div>

                    </div>

                    <div class="amount">
                        ₹<%= item.getSubtotal() %>
                    </div>

                </div>

            <% } %>

            <div class="summary-row">
                <span>Total Items</span>
                <span><%= checkoutCart.getTotalItems() %></span>
            </div>

            <div class="summary-row">
                <span>Item Subtotal</span>
                <span>₹<%= checkoutCart.getTotalAmount() %></span>
            </div>

            <div class="total">
                <span>Grand Total</span>
                <span>₹<%= checkoutCart.getTotalAmount() %></span>
            </div>

            <p class="secure-note">
                UPI is simulated for this portfolio demonstration.
                No real payment is collected.
            </p>

        </aside>

    </div>

    <a class="back-link" href="<%= checkoutCtx %>/cart">
        ← Back to Cart
    </a>

</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

<script>
(function () {

    const slides = document.querySelectorAll(".hero-slide");
    const dots = document.querySelectorAll(".hero-dot");

    if (slides.length === dots.length && slides.length > 0) {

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
    }

    const paymentRadios = document.querySelectorAll(
        'input[name="paymentMethod"]'
    );

    const paymentOptions = document.querySelectorAll(".payment-option");
    const paymentNote = document.getElementById("paymentNote");

    function updatePaymentSelection() {

        paymentOptions.forEach(option => {

            const radio = option.querySelector(
                'input[name="paymentMethod"]'
            );

            const selected = radio.checked;

            option.classList.toggle("selected", selected);

            const badge = option.querySelector(".payment-selected");

            if (badge) {
                badge.hidden = !selected;
            }
        });

        const selected = document.querySelector(
            'input[name="paymentMethod"]:checked'
        );

        if (selected && paymentNote) {

            if (selected.value === "UPI") {
                paymentNote.textContent =
                    "Demo UPI payment will be automatically marked as PAID when you place the order. No real transaction takes place.";
            } else {
                paymentNote.textContent =
                    "Cash on Delivery orders remain PENDING until the order is delivered.";
            }
        }
    }

    paymentRadios.forEach(radio => {
        radio.addEventListener("change", updatePaymentSelection);
    });

    updatePaymentSelection();

})();
</script>

</body>
</html>
