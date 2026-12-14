
package com.quickbite.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/order-success")
public class OrderSuccessServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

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

        Object lastOrderId = session.getAttribute("lastOrderId");
        String requestedOrderId = request.getParameter("orderId");

        if (lastOrderId == null || requestedOrderId == null
                || !lastOrderId.toString().equals(requestedOrderId)) {

            response.sendRedirect(
                request.getContextPath() + "/restaurants"
            );
            return;
        }

        request.setAttribute("orderId", lastOrderId);

        request.getRequestDispatcher(
            "/WEB-INF/views/checkout/order-success.jsp"
        ).forward(request, response);
    }
}
