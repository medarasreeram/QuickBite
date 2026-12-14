
package com.quickbite.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.quickbite.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("loggedInAdmin") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/admin/login");
            return;
        }

        long totalRestaurants = 0;
        long totalFoodItems = 0;
        long totalOrders = 0;
        long totalCustomers = 0;

        String restaurantSql =
                "SELECT COUNT(*) FROM restaurants";

        String foodSql =
                "SELECT COUNT(*) FROM food_items";

        String orderSql =
                "SELECT COUNT(*) FROM orders";

        String customerSql =
                "SELECT COUNT(*) FROM users WHERE role = 'CUSTOMER'";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            totalRestaurants = getCount(con, restaurantSql);
            totalFoodItems = getCount(con, foodSql);
            totalOrders = getCount(con, orderSql);
            totalCustomers = getCount(con, customerSql);

        } catch (SQLException e) {
            e.printStackTrace();

            request.setAttribute(
                    "dashboardError",
                    "Unable to load dashboard statistics. Check the database.");
        }

        request.setAttribute("totalRestaurants", totalRestaurants);
        request.setAttribute("totalFoodItems", totalFoodItems);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalCustomers", totalCustomers);

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/dashboard.jsp")
                .forward(request, response);
    }

    private long getCount(Connection con, String sql)
            throws SQLException {

        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getLong(1);
            }
        }

        return 0;
    }
}
