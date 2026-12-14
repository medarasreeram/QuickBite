
package com.quickbite.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import com.quickbite.model.Order;
import com.quickbite.model.User;
import com.quickbite.service.OrderService;
import com.quickbite.service.OrderServiceInterface;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private OrderServiceInterface orderService;

    @Override
    public void init() {
        orderService = new OrderService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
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

            List<Order> orders =
                orderService.getOrdersByUserId(user.getUserId());

            request.setAttribute("orders", orders);

            request.getRequestDispatcher(
                "/WEB-INF/views/checkout/my-orders.jsp"
            ).forward(request, response);

        } catch (SQLException | RuntimeException e) {

            throw new ServletException(
                "Unable to load your orders.",
                e
            );
        }
    }
}
