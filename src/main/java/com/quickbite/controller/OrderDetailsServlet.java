
package com.quickbite.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.quickbite.model.Order;
import com.quickbite.model.OrderItem;
import com.quickbite.model.User;
import com.quickbite.service.OrderItemService;
import com.quickbite.service.OrderService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/order-details")
public class OrderDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderService orderService;
    private OrderItemService orderItemService;

    @Override
    public void init() throws ServletException {
        orderService = new OrderService();
        orderItemService = new OrderItemService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        try {

            String orderIdParameter = request.getParameter("orderId");

            if (orderIdParameter == null ||
                orderIdParameter.trim().isEmpty()) {

                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            long orderId;

            try {
                orderId = Long.parseLong(orderIdParameter);
            } catch (NumberFormatException e) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            if (orderId <= 0) {
                response.sendRedirect(
                    request.getContextPath() + "/my-orders"
                );
                return;
            }

            // Verify that this order belongs to the logged-in user.
            List<Order> userOrders =
                orderService.getOrdersByUserId(user.getUserId());

            Order selectedOrder = null;

            for (Order order : userOrders) {

                if (order.getOrderId() == orderId) {
                    selectedOrder = order;
                    break;
                }
            }

            if (selectedOrder == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            // Retrieve the food items only after ownership verification.
            List<OrderItem> orderItems =
                orderItemService.getOrderItemsByOrderId(orderId);

            request.setAttribute("order", selectedOrder);
            request.setAttribute("orderItems", orderItems);

            request.getRequestDispatcher(
                "/WEB-INF/views/checkout/order-details.jsp"
            ).forward(request, response);

        } catch (SQLException e) {

            throw new ServletException(
                "Unable to retrieve order details.", e
            );
        }
    }
}
