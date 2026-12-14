
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    String ctx = request.getContextPath();
%>

<style>
.quickbite-footer,
.quickbite-footer * {
    box-sizing: border-box;
}

.quickbite-footer {
    width: 100%;
    background: #244C3A;
    color: #FFF8ED;
    padding: 48px 5% 22px;
    font-family: 'DM Sans', sans-serif;
}

.quickbite-footer-inner {
    width: 90%;
    max-width: 1350px;
    margin: auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 30px;
}

.quickbite-footer-brand {
    display: inline-block;
    color: #FFF8ED;
    font-size: 27px;
    font-weight: 800;
    text-decoration: none;
    letter-spacing: -1px;
    transition: color 0.25s ease;
}

.quickbite-footer-brand span {
    color: #E8B95D;
}

.quickbite-footer-brand:hover {
    color: #E8B95D;
}

.quickbite-footer-tagline {
    color: rgba(255,248,237,0.78);
    font-size: 13px;
    line-height: 1.7;
    margin-top: 9px;
}

.quickbite-footer-links {
    display: flex;
    align-items: center;
    gap: 28px;
    flex-wrap: wrap;
}

.quickbite-footer-links a {
    color: #FFF8ED;
    font-size: 13px;
    font-weight: 600;
    text-decoration: none;
    transition: color 0.25s ease;
}

.quickbite-footer-links a:hover {
    color: #E8B95D;
}

.quickbite-footer-divider {
    width: 90%;
    max-width: 1350px;
    margin: 32px auto 19px;
    border: none;
    border-top: 1px solid rgba(255,248,237,0.18);
}

.quickbite-footer-bottom {
    width: 90%;
    max-width: 1350px;
    margin: auto;
    text-align: center;
    color: rgba(255,248,237,0.72);
    font-size: 12px;
    line-height: 1.7;
}

@media(max-width: 600px) {
    .quickbite-footer {
        padding: 38px 5% 20px;
    }

    .quickbite-footer-inner {
        flex-direction: column;
        text-align: center;
    }

    .quickbite-footer-links {
        justify-content: center;
        gap: 20px;
    }
}
</style>

<footer class="quickbite-footer">

    <div class="quickbite-footer-inner">

        <div>

            <a href="<%= ctx %>/index.jsp"
               class="quickbite-footer-brand">
                Quick<span>Bite</span>
            </a>

            <p class="quickbite-footer-tagline">
                Bengaluru's food destination. Good food, great moments.
            </p>

        </div>

        <div class="quickbite-footer-links">

            <a href="<%= ctx %>/index.jsp">Home</a>

            <a href="<%= ctx %>/restaurants">Restaurants</a>

            <a href="<%= ctx %>/login">Sign In</a>

        </div>

    </div>

    <hr class="quickbite-footer-divider">

    <div class="quickbite-footer-bottom">
        © 2026 QuickBite. Delicious food, delivered to your door.
    </div>

</footer>
