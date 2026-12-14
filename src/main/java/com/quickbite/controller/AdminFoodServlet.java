package com.quickbite.controller;

import java.io.IOException;
import java.math.BigDecimal;

import com.quickbite.model.Food;
import com.quickbite.service.FoodService;
import com.quickbite.service.FoodServiceImpl;
import com.quickbite.service.CategoryService;
import com.quickbite.service.CategoryServiceImpl;
import com.quickbite.service.RestaurantService;
import com.quickbite.service.RestaurantServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/foods")
public class AdminFoodServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final FoodService foodService = new FoodServiceImpl();
    private final CategoryService categoryService = new CategoryServiceImpl();
    private final RestaurantService restaurantService = new RestaurantServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.setAttribute("foods", foodService.getAllFoods());
        request.setAttribute("categories", categoryService.getActiveCategories());
        request.setAttribute("restaurants", restaurantService.getAllRestaurants());

        request.getRequestDispatcher("/WEB-INF/views/admin/foods.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInAdmin") == null) {
            response.sendRedirect(request.getContextPath() + "/admin/login");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        String result = "error";

        try {
            if ("add".equals(action)) {

                Food food = readFood(request);
                result = foodService.addFood(food) ? "success" : "error";

            } else if ("update".equals(action)) {

                Food food = readFood(request);
                food.setFoodId(Long.parseLong(request.getParameter("foodId")));

                result = foodService.updateFood(food) ? "success" : "error";

            } else if ("toggleAvailability".equals(action)) {

                long foodId = Long.parseLong(request.getParameter("foodId"));
                boolean available = Boolean.parseBoolean(request.getParameter("available"));

                result = foodService.updateFoodAvailability(foodId, available)
                        ? "success" : "error";
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath()
                + "/admin/foods?result=" + result);
    }

    private Food readFood(HttpServletRequest request) {

        Food food = new Food();

        food.setRestaurantId(Long.parseLong(request.getParameter("restaurantId")));

        String categoryId = request.getParameter("categoryId");
        food.setCategoryId(categoryId == null || categoryId.trim().isEmpty()
                ? null : Long.parseLong(categoryId));

        food.setFoodName(request.getParameter("foodName").trim());
        food.setDescription(request.getParameter("description"));

        String price = request.getParameter("price");
        food.setPrice(new BigDecimal(price));

        food.setImageUrl(request.getParameter("imageUrl"));

        food.setVegetarian("true".equals(request.getParameter("vegetarian")));
        food.setAvailable("true".equals(request.getParameter("available")));

        String preparation = request.getParameter("preparationMinutes");
        food.setPreparationMinutes(
                preparation == null || preparation.trim().isEmpty()
                        ? 0 : Integer.parseInt(preparation)
        );

        return food;
    }
}