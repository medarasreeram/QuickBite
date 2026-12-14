
package com.quickbite.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.quickbite.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/customers")
public class AdminCustomerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    public static class Customer {
        private long userId;
        private String fullName;
        private String email;
        private String phone;
        private String status;
        private String createdAt;

        public long getUserId() { return userId; }
        public void setUserId(long userId) { this.userId = userId; }

        public String getFullName() { return fullName; }
        public void setFullName(String fullName) { this.fullName = fullName; }

        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }

        public String getPhone() { return phone; }
        public void setPhone(String phone) { this.phone = phone; }

        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }

        public String getCreatedAt() { return createdAt; }
        public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        List<Customer> customers = new ArrayList<>();

        String sql = "SELECT user_id, full_name, email, phone, status, created_at "
                   + "FROM users WHERE role = 'CUSTOMER' ORDER BY created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Customer customer = new Customer();

                customer.setUserId(rs.getLong("user_id"));
                customer.setFullName(rs.getString("full_name"));
                customer.setEmail(rs.getString("email"));
                customer.setPhone(rs.getString("phone"));
                customer.setStatus(rs.getString("status"));

                if (rs.getTimestamp("created_at") != null) {
                    customer.setCreatedAt(
                        rs.getTimestamp("created_at").toString()
                    );
                }

                customers.add(customer);
            }

            request.setAttribute("customers", customers);

            request.getRequestDispatcher(
                "/WEB-INF/views/admin/customers.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to load customers.", e);
        }
    }
}
