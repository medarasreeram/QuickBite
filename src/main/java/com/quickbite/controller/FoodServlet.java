
package com.quickbite.controller;

import java.io.IOException;
import java.util.List;

import com.quickbite.dao.FoodDAO;
import com.quickbite.dao.RestaurantDAO;
import com.quickbite.dao.impl.FoodDAOImpl;
import com.quickbite.dao.impl.RestaurantDAOImpl;
import com.quickbite.model.Food;
import com.quickbite.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class FoodServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private FoodDAO foodDAO;
    private RestaurantDAO restaurantDAO;

    @Override
    public void init() {
        foodDAO = new FoodDAOImpl();
        restaurantDAO = new RestaurantDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("restaurantId");

        if (id == null || id.isBlank()) {
            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Restaurant ID is required."
            );
            return;
        }

        try {
            long restaurantId = Long.parseLong(id);

            if (restaurantId <= 0) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid restaurant ID."
                );
                return;
            }

            Restaurant restaurant =
                restaurantDAO.getRestaurantById(restaurantId);

            if (restaurant == null
                    || !"ACTIVE".equalsIgnoreCase(restaurant.getStatus())) {

                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Restaurant not found."
                );
                return;
            }

            List<Food> foods =
                foodDAO.getFoodsByRestaurant(restaurantId);

            request.setAttribute("restaurant", restaurant);
            request.setAttribute("foods", foods);

            request.getRequestDispatcher(
                "/WEB-INF/views/restaurant/menu.jsp"
            ).forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid restaurant ID."
            );
        }
    }
}
