
package com.quickbite.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.List;

import com.quickbite.model.Order;
import com.quickbite.service.OrderService;
import com.quickbite.service.OrderServiceInterface;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final OrderServiceInterface orderService =
            new OrderService();

    private static final List<String> VALID_STATUSES =
            Arrays.asList(
                "PLACED",
                "CONFIRMED",
                "PREPARING",
                "OUT_FOR_DELIVERY",
                "DELIVERED",
                "CANCELLED"
            );

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(
                request.getContextPath() + "/admin/login"
            );
            return;
        }

        try {
            List<Order> orders = orderService.getAllOrders();

            request.setAttribute("orders", orders);

            request.getRequestDispatcher(
                "/WEB-INF/views/admin/orders.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(
                "Unable to load orders.",
                e
            );
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (request.getSession().getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(
                request.getContextPath() + "/admin/login"
            );
            return;
        }

        try {
            long orderId = Long.parseLong(
                request.getParameter("orderId")
            );

            String status = request.getParameter("orderStatus");

            if (!VALID_STATUSES.contains(status)) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid order status."
                );
                return;
            }

            boolean updated = orderService.updateOrderStatus(
                orderId,
                status
            );

            response.sendRedirect(
                request.getContextPath()
                + "/admin/orders?result="
                + (updated ? "success" : "error")
            );

        } catch (NumberFormatException e) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid order ID."
            );
        } catch (SQLException e) {
            throw new ServletException(
                "Unable to update order status.",
                e
            );
        }
    }
}
