
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="com.quickbite.model.User,com.quickbite.model.Cart" %>

<%!
    private String escapeHeader(String value) {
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

    User loggedInUser =
        (User) session.getAttribute("loggedInUser");

    Cart cart =
        (Cart) session.getAttribute("cart");

    int cartCount = cart == null ? 0 : cart.getTotalItems();

    String userName = loggedInUser == null
        ? ""
        : escapeHeader(loggedInUser.getFullName());
%>

<style>
.quickbite-header,
.quickbite-header * {
    box-sizing: border-box;
}

.quickbite-header {
    width: 100%;
    position: relative;
    z-index: 1000;
    background: #FFF8ED;
    border-bottom: 1px solid #E9DFD0;
    font-family: 'DM Sans', sans-serif;
}

.quickbite-nav {
    width: 90%;
    max-width: 1350px;
    min-height: 78px;
    margin: auto;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 25px;
}

.quickbite-brand {
    color: #244C3A;
    text-decoration: none;
    font-size: 27px;
    font-weight: 800;
    letter-spacing: -1px;
    white-space: nowrap;
}

.quickbite-brand .brand-bite,
.quickbite-brand .brand-dot {
    color: #F07836;
}

.quickbite-nav-links {
    display: flex;
    align-items: center;
    gap: 29px;
}

.quickbite-nav-links a {
    color: #292824;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: color 0.25s ease;
}

.quickbite-nav-links a:hover {
    color: #F07836;
}

.quickbite-actions {
    display: flex;
    align-items: center;
    gap: 17px;
}

.quickbite-user {
    color: #244C3A;
    font-size: 13px;
    font-weight: 700;
    white-space: nowrap;
}

.quickbite-cart {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    position: relative;
    color: #244C3A;
    text-decoration: none;
    padding: 8px;
    border: 1px solid transparent;
    border-radius: 10px;
    transition: 0.25s ease;
}

.quickbite-cart:hover {
    color: #F07836;
    background: #FFF0E5;
    border-color: #F07836;
    transform: translateY(-2px);
}

.quickbite-cart svg {
    width: 35px;
    height: 35px;
    display: block;
}

.quickbite-cart-count {
    position: absolute;
    top: 0;
    right: -3px;
    min-width: 19px;
    height: 19px;
    padding: 0 5px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    background: #F07836;
    color: #FFFFFF;
    border: 2px solid #FFF8ED;
    border-radius: 50px;
    font-size: 10px;
    font-weight: 800;
}

.quickbite-login,
.quickbite-logout {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 11px 21px;
    background: #F07836;
    color: #FFFFFF;
    border: 1px solid #F07836;
    border-radius: 8px;
    font-family: inherit;
    font-size: 13px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.25s ease;
}

.quickbite-login:hover,
.quickbite-logout:hover {
    background: #D96122;
    border-color: #D96122;
    transform: translateY(-2px);
}

.quickbite-logout-form {
    margin: 0;
}

@media(max-width: 850px) {
    .quickbite-nav {
        width: 94%;
        flex-wrap: wrap;
        padding: 15px 0;
        gap: 15px;
    }

    .quickbite-nav-links {
        order: 3;
        width: 100%;
        justify-content: center;
        gap: 24px;
        padding: 10px 0 3px;
    }

    .quickbite-actions {
        gap: 10px;
    }
}

@media(max-width: 480px) {
    .quickbite-brand {
        font-size: 23px;
    }

    .quickbite-user {
        display: none;
    }

    .quickbite-nav-links {
        gap: 18px;
    }

    .quickbite-nav-links a {
        font-size: 12px;
    }

    .quickbite-login,
    .quickbite-logout {
        padding: 9px 13px;
        font-size: 12px;
    }

    .quickbite-cart svg {
        width: 30px;
        height: 30px;
    }
}
</style>

<header class="quickbite-header">
    <nav class="quickbite-nav">

        <a href="<%= ctx %>/index.jsp" class="quickbite-brand">
            Quick<span class="brand-bite">Bite</span><span class="brand-dot">.</span>
        </a>

        <div class="quickbite-nav-links">
            <a href="<%= ctx %>/index.jsp">Home</a>
            <a href="<%= ctx %>/restaurants">Restaurants</a>

            <% if (loggedInUser != null) { %>
                <a href="<%= ctx %>/my-orders">My Orders</a>
            <% } %>
        </div>

        <div class="quickbite-actions">

            <% if (loggedInUser != null) { %>
                <span class="quickbite-user">
                    Hi, <%= userName %>
                </span>
            <% } %>

            <!-- Cart is visible to guests and logged-in customers -->
            <a href="<%= ctx %>/cart"
               class="quickbite-cart"
               aria-label="Cart, <%= cartCount %> items"
               title="Your Cart">

                <svg viewBox="0 0 48 48"
                     fill="none"
                     stroke="currentColor"
                     stroke-width="2"
                     stroke-linecap="round"
                     stroke-linejoin="round"
                     aria-hidden="true">

                    <circle cx="11" cy="34" r="8"/>
                    <circle cx="37" cy="34" r="8"/>

                    <path d="M11 34 L19 20 L28 34 L11 34"/>
                    <path d="M19 20 L37 34"/>
                    <path d="M28 34 L34 20 L37 34"/>

                    <path d="M15 17 H22"/>
                    <path d="M19 20 L17 17"/>
                    <path d="M31 17 H37"/>
                    <path d="M34 20 L37 17"/>

                    <path d="M27 7 H43 L41 17 H29 Z"
                          fill="#E8B95D"
                          stroke="#244C3A"/>

                    <path d="M31 7 V4 H39 V7"/>
                    <path d="M35 11 V14"/>
                </svg>

                <span class="quickbite-cart-count">
                    <%= cartCount %>
                </span>
            </a>

            <% if (loggedInUser != null) { %>

                <form action="<%= ctx %>/logout"
                      method="post"
                      class="quickbite-logout-form">

                    <button type="submit" class="quickbite-logout">
                        Logout
                    </button>
                </form>

            <% } else { %>

                <a href="<%= ctx %>/login" class="quickbite-login">
                    Sign In
                </a>

            <% } %>

        </div>
    </nav>
</header>
