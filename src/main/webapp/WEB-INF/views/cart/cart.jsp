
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
    Cart cart = (Cart) session.getAttribute("cart");
    String ctx = request.getContextPath();
    String fallbackImage = ctx + "/assets/images/food-placeholder.png";
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Cart | QuickBite</title>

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
    font-family: 'DM Sans', sans-serif;
}

.container {
    width: 90%;
    max-width: 1250px;
    margin: 45px auto 70px;
}

.page-heading {
    margin-bottom: 30px;
}

.page-title {
    color: #244C3A;
    font-size: 34px;
    font-weight: 800;
    letter-spacing: -1px;
    margin-bottom: 8px;
}

.page-subtitle {
    color: #77736B;
    font-size: 14px;
    line-height: 1.7;
}

.cart-layout {
    display: grid;
    grid-template-columns: minmax(0, 1.7fr) minmax(280px, 0.9fr);
    gap: 28px;
    align-items: start;
}

.cart-section {
    min-width: 0;
}

.section-heading {
    color: #244C3A;
    font-size: 19px;
    font-weight: 700;
    margin-bottom: 17px;
}

.cart-item {
    display: flex;
    align-items: center;
    gap: 20px;
    padding: 19px;
    margin-bottom: 15px;
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 13px;
    box-shadow: 0 5px 18px rgba(41,40,36,0.035);
    transition: 0.25s ease;
}

.cart-item:hover {
    border-color: #F07836;
    box-shadow: 0 10px 25px rgba(240,120,54,0.10);
    transform: translateY(-2px);
}

.food-image {
    width: 125px;
    height: 115px;
    object-fit: cover;
    border-radius: 10px;
    flex-shrink: 0;
    background: #F1E9DD;
}

.item-details {
    flex: 1;
    min-width: 0;
}

.food-name {
    color: #244C3A;
    font-size: 18px;
    font-weight: 800;
    margin-bottom: 8px;
    overflow-wrap: anywhere;
}

.unit-price {
    color: #77736B;
    font-size: 13px;
}

.item-subtotal {
    color: #F07836;
    font-size: 16px;
    font-weight: 800;
    margin-top: 9px;
}

.item-actions {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 12px;
}

.quantity-controls {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 5px;
    background: #FFF8ED;
    border: 1px solid #E9DFD0;
    border-radius: 50px;
}

.quantity-controls form {
    display: flex;
}

.quantity-controls button {
    width: 31px;
    height: 31px;
    border: none;
    border-radius: 50%;
    font-size: 20px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.2s;
}

.minus-button {
    background: #F4E9DA;
    color: #244C3A;
}

.minus-button:hover {
    background: #E9D8C3;
}

.plus-button {
    background: #F07836;
    color: #FFFFFF;
}

.plus-button:hover {
    background: #D96122;
}

.quantity-number {
    min-width: 20px;
    text-align: center;
    font-weight: 800;
    color: #244C3A;
}

.remove-form {
    margin: 0;
}

.remove-button {
    background: transparent;
    border: none;
    color: #B94C43;
    font-family: inherit;
    font-size: 12px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.2s;
}

.remove-button:hover {
    color: #D32F2F;
    text-decoration: underline;
}

.summary-section {
    position: sticky;
    top: 25px;
    background: #FFFFFF;
    border: 1px solid #E9DFD0;
    border-radius: 14px;
    padding: 25px;
    box-shadow: 0 8px 25px rgba(41,40,36,0.055);
}

.summary-title {
    color: #244C3A;
    font-size: 23px;
    font-weight: 800;
    margin-bottom: 22px;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 17px;
    color: #77736B;
    font-size: 14px;
}

.summary-row strong {
    color: #292824;
    white-space: nowrap;
}

.summary-divider {
    border: none;
    border-top: 1px solid #EFE4D5;
    margin: 20px 0;
}

.grand-total {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    margin-bottom: 22px;
}

.grand-total span {
    color: #244C3A;
    font-weight: 700;
}

.grand-total strong {
    color: #F07836;
    font-size: 25px;
    white-space: nowrap;
}

.checkout-button {
    display: block;
    width: 100%;
    text-align: center;
    background: #F07836;
    color: #FFFFFF;
    padding: 14px 18px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 800;
    transition: 0.25s;
}

.checkout-button:hover {
    background: #D96122;
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(240,120,54,0.20);
}

.continue-link {
    display: block;
    text-align: center;
    margin-top: 17px;
    color: #244C3A;
    text-decoration: none;
    font-size: 13px;
    font-weight: 700;
}

.continue-link:hover {
    color: #F07836;
}

.delivery-note {
    margin-top: 17px;
    color: #999187;
    font-size: 11px;
    line-height: 1.7;
    text-align: center;
}

.empty {
    padding: 65px 25px;
    text-align: center;
    background: #FFFFFF;
    border: 1px solid #EFE4D5;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(41,40,36,0.045);
}

.empty-icon {
    font-size: 45px;
    margin-bottom: 15px;
}

.empty h2 {
    color: #244C3A;
    margin-bottom: 12px;
    font-size: 25px;
    font-weight: 800;
}

.empty p {
    color: #77736B;
    font-size: 14px;
    margin-bottom: 22px;
}

.empty-button {
    display: inline-block;
    padding: 12px 22px;
    background: #F07836;
    color: #FFFFFF;
    text-decoration: none;
    border-radius: 8px;
    font-weight: 800;
    transition: 0.25s;
}

.empty-button:hover {
    background: #D96122;
    transform: translateY(-2px);
}

@media(max-width: 850px) {
    .cart-layout {
        grid-template-columns: 1fr;
    }

    .summary-section {
        position: static;
    }
}

@media(max-width: 550px) {
    .container {
        width: 92%;
        margin-top: 30px;
    }

    .page-title {
        font-size: 29px;
    }

    .cart-item {
        gap: 12px;
        padding: 12px;
        flex-wrap: wrap;
    }

    .food-image {
        width: 90px;
        height: 90px;
    }

    .food-name {
        font-size: 15px;
    }

    .item-actions {
        width: 100%;
        flex-direction: row;
        justify-content: space-between;
        align-items: center;
        padding-left: 102px;
    }
}

@media(prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        transition-duration: 0.01ms !important;
    }
}
</style>
</head>

<body>

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<main class="container">

    <div class="page-heading">
        <h1 class="page-title">My Cart</h1>
        <p class="page-subtitle">
            Review your delicious selections before checkout.
        </p>
    </div>

    <% if (cart == null || cart.getItems().isEmpty()) { %>

        <div class="empty">
            <div class="empty-icon">🛒</div>
            <h2>Your cart is empty</h2>
            <p>Add delicious food from a restaurant to get started.</p>

            <a class="empty-button" href="<%= ctx %>/restaurants">
                Explore Restaurants
            </a>
        </div>

    <% } else { %>

        <div class="cart-layout">

            <section class="cart-section">

                <h2 class="section-heading">
                    Your Items (<%= cart.getTotalItems() %>)
                </h2>

                <% for (CartItem item : cart.getItems()) {

                    String imageUrl = item.getImageUrl();

                    if (imageUrl == null || imageUrl.trim().isEmpty()) {
                        imageUrl = fallbackImage;
                    } else if (!imageUrl.startsWith("http://")
                            && !imageUrl.startsWith("https://")) {
                        imageUrl = ctx + "/" + imageUrl.replaceFirst("^/+", "");
                    }

                    String safeImageUrl = esc(imageUrl);
                    String safeFoodName = esc(item.getFoodName());
                %>

                    <article class="cart-item">

                        <img
                            class="food-image"
                            src="<%= safeImageUrl %>"
                            alt="<%= safeFoodName %>"
                            onerror="this.onerror=null;this.src='<%= fallbackImage %>';"
                        >

                        <div class="item-details">

                            <h3 class="food-name">
                                <%= safeFoodName %>
                            </h3>

                            <p class="unit-price">
                                Unit price: ₹<%= item.getPrice() %>
                            </p>

                            <p class="item-subtotal">
                                ₹<%= item.getSubtotal() %>
                            </p>

                        </div>

                        <div class="item-actions">

                            <div class="quantity-controls">

                                <% if (item.getQuantity() > 1) { %>

                                    <form action="<%= ctx %>/cart" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="foodId" value="<%= item.getFoodId() %>">
                                        <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">

                                        <button type="submit"
                                                class="minus-button"
                                                aria-label="Decrease quantity">
                                            −
                                        </button>
                                    </form>

                                <% } else { %>

                                    <button type="button"
                                            class="minus-button"
                                            disabled
                                            aria-label="Minimum quantity reached"
                                            style="opacity:0.4;cursor:not-allowed;">
                                        −
                                    </button>

                                <% } %>

                                <span class="quantity-number">
                                    <%= item.getQuantity() %>
                                </span>

                                <% if (item.getQuantity() < 99) { %>

                                    <form action="<%= ctx %>/cart" method="post">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="foodId" value="<%= item.getFoodId() %>">
                                        <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">

                                        <button type="submit"
                                                class="plus-button"
                                                aria-label="Increase quantity">
                                            +
                                        </button>
                                    </form>

                                <% } else { %>

                                    <button type="button"
                                            class="plus-button"
                                            disabled
                                            aria-label="Maximum quantity reached"
                                            style="opacity:0.4;cursor:not-allowed;">
                                        +
                                    </button>

                                <% } %>

                            </div>

                            <form class="remove-form"
                                  action="<%= ctx %>/cart"
                                  method="post"
                                  onsubmit="return confirm('Remove this item from your cart?');">

                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="foodId" value="<%= item.getFoodId() %>">

                                <button type="submit" class="remove-button">
                                    Remove item
                                </button>

                            </form>

                        </div>

                    </article>

                <% } %>

                <a class="continue-link"
                   href="<%= ctx %>/menu?restaurantId=<%= cart.getRestaurantId() %>">
                    ← Continue Shopping
                </a>

            </section>

            <aside class="summary-section">

                <h2 class="summary-title">Bill Summary</h2>

                <div class="summary-row">
                    <span>Total items</span>
                    <strong><%= cart.getTotalItems() %></strong>
                </div>

                <div class="summary-row">
                    <span>Item subtotal</span>
                    <strong>₹<%= cart.getTotalAmount() %></strong>
                </div>

                <hr class="summary-divider">

                <div class="grand-total">
                    <span>Grand Total</span>
                    <strong>₹<%= cart.getTotalAmount() %></strong>
                </div>

                <a href="<%= ctx %>/checkout" class="checkout-button">
                    Proceed to Checkout →
                </a>

                <p class="delivery-note">
                    Delivery charges and applicable taxes, if any,
                    will be shown during checkout.
                </p>

            </aside>

        </div>

    <% } %>

</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />

</body>
</html>
