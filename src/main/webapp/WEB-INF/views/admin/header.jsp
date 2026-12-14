
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
    String adminCtx = request.getContextPath();

    com.quickbite.model.User loggedInAdmin =
        (com.quickbite.model.User) session.getAttribute("loggedInAdmin");

    String adminName = loggedInAdmin != null
        && loggedInAdmin.getFullName() != null
        ? loggedInAdmin.getFullName() : "Administrator";

    adminName = adminName.replace("&", "&amp;")
                         .replace("<", "&lt;")
                         .replace(">", "&gt;")
                         .replace("\"", "&quot;")
                         .replace("'", "&#39;");
%>

<header class="admin-header">

    <a href="<%= adminCtx %>/admin/dashboard" class="admin-brand">
        <span class="brand-name">Quick<span class="brand-orange">Bite.</span></span>
        <span class="brand-label">ADMIN PANEL</span>
    </a>

    <nav class="admin-nav">

        <a href="<%= adminCtx %>/admin/dashboard">
            Dashboard
        </a>

        <a href="<%= adminCtx %>/admin/restaurants">
            Restaurants
        </a>

        <div class="admin-welcome">
            Welcome, <strong><%= adminName %></strong>
        </div>

        <form action="<%= adminCtx %>/admin/logout" method="post">
            <button type="submit" class="admin-logout">
                Logout
            </button>
        </form>

    </nav>

</header>

<style>

.admin-header {
    min-height: 82px;
    width: 100%;
    padding: 13px 7%;
    background: #244C3A;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 25px;
    font-family: 'DM Sans', sans-serif;
    position: relative;
    z-index: 10;
}

.admin-brand {
    display: flex;
    flex-direction: column;
    text-decoration: none;
    flex-shrink: 0;
}

.brand-name {
    color: #FFF8ED;
    font-family: 'Poppins', sans-serif;
    font-size: 27px;
    font-weight: 800;
    letter-spacing: -1px;
    line-height: 1.2;
}

.brand-orange {
    color: #F07836;
}

.brand-label {
    color: #E8B95D;
    font-size: 9px;
    font-weight: 800;
    letter-spacing: 3px;
    margin-top: 5px;
}

.admin-nav {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 27px;
}

.admin-nav > a {
    color: #FFF8ED;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    transition: color 0.25s ease;
    white-space: nowrap;
}

.admin-nav > a:hover {
    color: #E8B95D;
}

.admin-welcome {
    color: rgba(255,248,237,0.8);
    font-size: 12px;
    white-space: nowrap;
}

.admin-welcome strong {
    color: #FFF8ED;
    font-weight: 800;
}

.admin-nav form {
    margin: 0;
}

.admin-logout {
    padding: 11px 22px;
    background: #F07836;
    border: none;
    border-radius: 30px;
    color: #ffffff;
    font-size: 11px;
    font-weight: 800;
    cursor: pointer;
    transition: 0.3s ease;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

.admin-logout:hover {
    background: #FFF8ED;
    color: #244C3A;
    transform: translateY(-2px);
}

@media (max-width: 850px) {

    .admin-header {
        padding: 16px 5%;
        flex-direction: column;
        align-items: flex-start;
    }

    .admin-nav {
        width: 100%;
        justify-content: flex-start;
        flex-wrap: wrap;
        gap: 17px;
    }

}

@media (max-width: 500px) {

    .admin-nav {
        gap: 14px;
    }

    .admin-welcome {
        width: 100%;
    }

}

</style>
