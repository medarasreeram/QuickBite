
package com.quickbite.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.quickbite.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/reports")
public class AdminReportsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String revenueSql =
            "SELECT " +
            "COALESCE(SUM(CASE WHEN UPPER(payment_status)='PAID' " +
            "THEN amount ELSE 0 END),0) AS total_revenue, " +
            "COALESCE(SUM(CASE WHEN UPPER(payment_status)='PAID' " +
            "AND paid_at >= CURDATE() " +
            "AND paid_at < CURDATE() + INTERVAL 1 DAY " +
            "THEN amount ELSE 0 END),0) AS today_revenue, " +
            "COALESCE(SUM(CASE WHEN UPPER(payment_status)='PAID' " +
            "AND paid_at >= DATE_FORMAT(CURDATE(),'%Y-%m-01') " +
            "THEN amount ELSE 0 END),0) AS monthly_revenue, " +
            "COALESCE(SUM(CASE WHEN UPPER(payment_status)='PENDING' " +
            "THEN amount ELSE 0 END),0) AS pending_amount " +
            "FROM payments";

        String ordersSql =
            "SELECT COUNT(*) AS total_orders FROM orders";

        String restaurantSql =
            "SELECT r.restaurant_name, " +
            "COUNT(DISTINCT o.order_id) AS total_orders, " +
            "COALESCE(SUM(CASE WHEN UPPER(p.payment_status)='PAID' " +
            "THEN p.amount ELSE 0 END),0) AS revenue " +
            "FROM restaurants r " +
            "LEFT JOIN orders o ON r.restaurant_id=o.restaurant_id " +
            "LEFT JOIN payments p ON o.order_id=p.order_id " +
            "GROUP BY r.restaurant_id, r.restaurant_name " +
            "ORDER BY revenue DESC";

        String dailySql =
            "SELECT DATE(paid_at) AS earning_date, " +
            "SUM(amount) AS revenue " +
            "FROM payments " +
            "WHERE UPPER(payment_status)='PAID' " +
            "AND paid_at >= CURDATE() - INTERVAL 6 DAY " +
            "AND paid_at < CURDATE() + INTERVAL 1 DAY " +
            "GROUP BY DATE(paid_at) ORDER BY earning_date";

        try (Connection con = DBConnection.getConnection()) {

            BigDecimal totalRevenue = BigDecimal.ZERO;
            BigDecimal todayRevenue = BigDecimal.ZERO;
            BigDecimal monthlyRevenue = BigDecimal.ZERO;
            BigDecimal pendingAmount = BigDecimal.ZERO;
            long totalOrders = 0;

            try (PreparedStatement ps = con.prepareStatement(revenueSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalRevenue = rs.getBigDecimal("total_revenue");
                    todayRevenue = rs.getBigDecimal("today_revenue");
                    monthlyRevenue = rs.getBigDecimal("monthly_revenue");
                    pendingAmount = rs.getBigDecimal("pending_amount");
                }
            }

            try (PreparedStatement ps = con.prepareStatement(ordersSql);
                 ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    totalOrders = rs.getLong("total_orders");
                }
            }

            List<Map<String, Object>> restaurantPerformance =
                new ArrayList<>();

            try (PreparedStatement ps = con.prepareStatement(restaurantSql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> item = new LinkedHashMap<>();

                    item.put("restaurantName",
                        rs.getString("restaurant_name"));
                    item.put("totalOrders",
                        rs.getLong("total_orders"));
                    item.put("revenue",
                        rs.getBigDecimal("revenue"));

                    restaurantPerformance.add(item);
                }
            }

            List<Map<String, Object>> dailyEarnings =
                new ArrayList<>();

            try (PreparedStatement ps = con.prepareStatement(dailySql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> item = new LinkedHashMap<>();

                    item.put("date", rs.getDate("earning_date"));
                    item.put("revenue", rs.getBigDecimal("revenue"));

                    dailyEarnings.add(item);
                }
            }

            request.setAttribute("totalRevenue", totalRevenue);
            request.setAttribute("todayRevenue", todayRevenue);
            request.setAttribute("monthlyRevenue", monthlyRevenue);
            request.setAttribute("pendingAmount", pendingAmount);
            request.setAttribute("totalOrders", totalOrders);

            request.setAttribute(
                "restaurantPerformance", restaurantPerformance);

            request.setAttribute("dailyEarnings", dailyEarnings);

            request.getRequestDispatcher(
                "/WEB-INF/views/admin/reports.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load financial reports.", e);
        }
    }
}
