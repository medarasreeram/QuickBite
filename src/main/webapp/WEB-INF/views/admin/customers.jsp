
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.quickbite.controller.AdminCustomerServlet.Customer" %>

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

    List<Customer> customers =
        (List<Customer>) request.getAttribute("customers");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Management | QuickBite</title>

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

.customers-container {
    max-width: 1400px;
    margin: auto;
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
    color: #244C3A;
    margin: 0 0 6px;
}

.page-heading p {
    color: #77736B;
    margin: 0;
}

.back-link {
    text-decoration: none;
    color: #244C3A;
    font-weight: 700;
}

.summary-card {
    background: #244C3A;
    color: white;
    padding: 23px 27px;
    border-radius: 14px;
    margin-bottom: 25px;
    max-width: 250px;
}

.summary-card span {
    display: block;
    font-size: 13px;
    opacity: .85;
    margin-bottom: 8px;
}

.summary-card strong {
    font-family: 'Poppins', sans-serif;
    font-size: 30px;
}

.customers-card {
    background: white;
    border: 1px solid #F0E6D8;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 5px 20px rgba(41,40,36,.05);
}

.card-heading {
    padding: 22px 25px;
    border-bottom: 1px solid #F0E6D8;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.card-heading h2 {
    font-family: 'Poppins', sans-serif;
    font-size: 19px;
    color: #244C3A;
    margin: 0;
}

.search-box {
    padding: 10px 13px;
    width: 270px;
    max-width: 100%;
    border: 1px solid #E5D9C8;
    border-radius: 8px;
    font-family: inherit;
    outline: none;
}

.search-box:focus {
    border-color: #F07836;
}

.table-scroll {
    overflow-x: auto;
}

table {
    width: 100%;
    min-width: 850px;
    border-collapse: collapse;
}

th {
    background: #FFF8ED;
    color: #655F54;
    text-align: left;
    padding: 15px 18px;
    font-size: 12px;
    text-transform: uppercase;
    letter-spacing: .5px;
}

td {
    padding: 17px 18px;
    border-top: 1px solid #F3EDE4;
    font-size: 13px;
}

.customer-name {
    color: #244C3A;
    font-weight: 700;
}

.customer-id {
    color: #827D73;
    font-size: 12px;
    margin-top: 4px;
}

.customer-status {
    display: inline-block;
    padding: 6px 11px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
    background: #E4F2E7;
    color: #244C3A;
}

.customer-status.inactive,
.customer-status.blocked,
.customer-status.suspended {
    background: #FCE7DF;
    color: #B74728;
}

.muted {
    color: #827D73;
}

.empty-state {
    text-align: center;
    padding: 55px 20px;
    color: #77736B;
}

.empty-state h3 {
    font-family: 'Poppins', sans-serif;
    color: #244C3A;
}

@media(max-width: 700px) {
    .customers-container {
        padding: 25px 15px 45px;
    }

    .page-heading h1 {
        font-size: 24px;
    }

    .search-box {
        width: 100%;
    }
}
</style>
</head>

<body>

<jsp:include page="header.jsp" />

<main class="customers-container">

    <div class="page-heading">
        <div>
            <h1>Customer Management</h1>
            <p>View and monitor registered QuickBite customers.</p>
        </div>

        <a class="back-link"
           href="<%= ctx %>/admin/dashboard">
            ← Back to Dashboard
        </a>
    </div>

    <div class="summary-card">
        <span>Total Registered Customers</span>
        <strong><%= customers == null ? 0 : customers.size() %></strong>
    </div>

    <section class="customers-card">

        <div class="card-heading">
            <h2>All Customers</h2>

            <input type="text"
                   id="customerSearch"
                   class="search-box"
                   placeholder="Search name, email or phone..."
                   oninput="filterCustomers()">
        </div>

        <% if (customers == null || customers.isEmpty()) { %>

            <div class="empty-state">
                <h3>No customers found</h3>
                <p>Registered customer accounts will appear here.</p>
            </div>

        <% } else { %>

            <div class="table-scroll">
                <table>
                    <thead>
                        <tr>
                            <th>Customer</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Account Status</th>
                            <th>Registered On</th>
                        </tr>
                    </thead>

                    <tbody id="customerTable">

                    <% for (Customer customer : customers) {
                        String status = customer.getStatus() == null
                            ? "UNKNOWN" : customer.getStatus();
                    %>

                        <tr class="customer-row">
                            <td>
                                <div class="customer-name">
                                    <%= esc(customer.getFullName()) %>
                                </div>
                                <div class="customer-id">
                                    Customer #<%= customer.getUserId() %>
                                </div>
                            </td>

                            <td><%= esc(customer.getEmail()) %></td>

                            <td><%= esc(customer.getPhone()) %></td>

                            <td>
                                <span class="customer-status <%= esc(status.toLowerCase()) %>">
                                    <%= esc(status) %>
                                </span>
                            </td>

                            <td class="muted">
                                <%= esc(customer.getCreatedAt()) %>
                            </td>
                        </tr>

                    <% } %>

                    </tbody>
                </table>
            </div>

        <% } %>

    </section>

</main>

<script>
function filterCustomers() {
    const keyword = document
        .getElementById("customerSearch")
        .value.toLowerCase().trim();

    document.querySelectorAll(".customer-row").forEach(function(row) {
        row.style.display = row.innerText.toLowerCase().includes(keyword)
            ? ""
            : "none";
    });
}
</script>

</body>
</html>
