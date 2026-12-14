
package com.quickbite.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.quickbite.model.Cart;
import com.quickbite.model.User;
import com.quickbite.service.OrderService;
import com.quickbite.service.OrderServiceInterface;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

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

        if (session == null
                || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/checkout/checkout.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        String fullName = request.getParameter("fullName");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String landmark = request.getParameter("landmark");
        String paymentMethod = request.getParameter("paymentMethod");

        if (fullName == null || fullName.trim().isEmpty()
                || fullName.trim().length() > 100
                || phone == null || !phone.trim().matches("[0-9]{10}")
                || address == null || address.trim().isEmpty()
                || address.trim().length() > 500
                || (landmark != null && landmark.trim().length() > 150)) {

            request.setAttribute(
                "errorMessage",
                "Please enter valid delivery details."
            );

            request.getRequestDispatcher(
                "/WEB-INF/views/checkout/checkout.jsp"
            ).forward(request, response);
            return;
        }

        if (paymentMethod == null
                || (!"COD".equalsIgnoreCase(paymentMethod.trim())
                && !"UPI".equalsIgnoreCase(paymentMethod.trim()))) {

            request.setAttribute(
                "errorMessage",
                "Please select a valid payment method."
            );

            request.getRequestDispatcher(
                "/WEB-INF/views/checkout/checkout.jsp"
            ).forward(request, response);
            return;
        }

        paymentMethod = paymentMethod.trim().toUpperCase();

        String deliveryAddressSnapshot =
                "Name: " + fullName.trim()
                + "\nPhone: " + phone.trim()
                + "\nAddress: " + address.trim();

        if (landmark != null && !landmark.trim().isEmpty()) {
            deliveryAddressSnapshot +=
                    "\nLandmark: " + landmark.trim();
        }

        try {

            long orderId = orderService.placeOrder(
                user.getUserId(),
                cart,
                deliveryAddressSnapshot,
                paymentMethod
            );

            // Save payment details for the redirected success page.
            session.setAttribute("lastOrderId", orderId);
            session.setAttribute("lastPaymentMethod", paymentMethod);

            String paymentStatus = "UPI".equals(paymentMethod)
                    ? "PAID"
                    : "PENDING";

            session.setAttribute("lastPaymentStatus", paymentStatus);

            // Clear cart only after successful order placement.
            session.removeAttribute("cart");

            session.removeAttribute("checkoutFullName");
            session.removeAttribute("checkoutPhone");
            session.removeAttribute("checkoutAddress");
            session.removeAttribute("checkoutLandmark");

            response.sendRedirect(
                request.getContextPath()
                + "/order-success?orderId=" + orderId
            );

        } catch (SQLException | RuntimeException e) {

            e.printStackTrace();

            request.setAttribute(
                "errorMessage",
                "We could not place your order. Please try again. Your cart has been preserved."
            );

            request.getRequestDispatcher(
                "/WEB-INF/views/checkout/checkout.jsp"
            ).forward(request, response);
        }
    }
}
