
package com.quickbite.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import com.quickbite.model.Restaurant;
import com.quickbite.service.RestaurantService;
import com.quickbite.service.RestaurantServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/restaurants")
public class AdminRestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final RestaurantService restaurantService =
            new RestaurantServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        List<Restaurant> restaurants =
                restaurantService.getAllRestaurants();

        request.setAttribute("restaurants", restaurants);

        request.getRequestDispatcher(
                "/WEB-INF/views/admin/restaurants.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        String action = request.getParameter("action");
        boolean success = false;

        try {
            if ("add".equals(action)) {
                Restaurant restaurant = buildRestaurant(request);
                restaurant.setOpen(true);
                restaurant.setStatus("ACTIVE");

                success = restaurantService.addRestaurant(restaurant);

            } else if ("update".equals(action)) {
                long restaurantId =
                        Long.parseLong(request.getParameter("restaurantId"));

                Restaurant restaurant = buildRestaurant(request);
                restaurant.setRestaurantId(restaurantId);

                success = restaurantService.updateRestaurant(restaurant);

            } else if ("toggleOpen".equals(action)) {
                long restaurantId =
                        Long.parseLong(request.getParameter("restaurantId"));

                boolean isOpen =
                        Boolean.parseBoolean(request.getParameter("isOpen"));

                success = restaurantService.updateRestaurantOpenStatus(
                        restaurantId, isOpen);

            } else if ("toggleStatus".equals(action)) {
                long restaurantId =
                        Long.parseLong(request.getParameter("restaurantId"));

                String status = request.getParameter("status");

                if (!"ACTIVE".equals(status) && !"INACTIVE".equals(status)) {
                    throw new IllegalArgumentException("Invalid restaurant status.");
                }

                success = restaurantService.updateRestaurantStatus(
                        restaurantId, status);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(
                request.getContextPath() + "/admin/restaurants?result="
                + (success ? "success" : "error")
        );
    }

    private Restaurant buildRestaurant(HttpServletRequest request) {
        Restaurant restaurant = new Restaurant();

        restaurant.setRestaurantName(
                request.getParameter("restaurantName").trim());

        restaurant.setDescription(
                request.getParameter("description"));

        restaurant.setAddress(
                request.getParameter("address"));

        restaurant.setCity(
                request.getParameter("city").trim());

        restaurant.setImageUrl(
                request.getParameter("imageUrl"));

        String rating = request.getParameter("rating");
        restaurant.setRating(
                rating == null || rating.trim().isEmpty()
                        ? BigDecimal.ZERO
                        : new BigDecimal(rating));

        String delivery = request.getParameter("estimatedDeliveryMinutes");
        restaurant.setEstimatedDeliveryMinutes(
                delivery == null || delivery.trim().isEmpty()
                        ? 45
                        : Integer.parseInt(delivery));

        String minimumOrder = request.getParameter("minimumOrderAmount");
        restaurant.setMinimumOrderAmount(
                minimumOrder == null || minimumOrder.trim().isEmpty()
                        ? BigDecimal.ZERO
                        : new BigDecimal(minimumOrder));

        return restaurant;
    }
}
