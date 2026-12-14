
package com.quickbite.controller;

import java.io.IOException;
import java.util.List;

import com.quickbite.dao.FoodDAO;
import com.quickbite.dao.impl.FoodDAOImpl;
import com.quickbite.model.Food;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/food-search")
public class FoodSearchServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final FoodDAO foodDAO = new FoodDAOImpl();

    private String escapeJson(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\b", "\\b")
                    .replace("\f", "\\f")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("keyword");

        if (keyword == null) {
            keyword = "";
        }

        keyword = keyword.trim();

        // Prevent unnecessary database searches for empty input.
        if (keyword.isEmpty()) {
            if ("json".equalsIgnoreCase(request.getParameter("format"))) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("{\"foods\":[]}");
                return;
            }

            request.setAttribute("keyword", keyword);
            request.setAttribute("foods", List.of());

            request.getRequestDispatcher(
                "/WEB-INF/views/food/search-results.jsp"
            ).forward(request, response);

            return;
        }

        List<Food> foods = foodDAO.searchFoods(keyword);

        // AJAX live-search response.
        if ("json".equalsIgnoreCase(request.getParameter("format"))) {

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");

            StringBuilder json = new StringBuilder();

            json.append("{\"foods\":[");

            for (int i = 0; i < foods.size(); i++) {

                Food food = foods.get(i);

                if (i > 0) {
                    json.append(",");
                }

                json.append("{")
                    .append("\"foodId\":").append(food.getFoodId()).append(",")
                    .append("\"restaurantId\":").append(food.getRestaurantId()).append(",")
                    .append("\"foodName\":\"")
                    .append(escapeJson(food.getFoodName())).append("\",")
                    .append("\"restaurantName\":\"")
                    .append(escapeJson(food.getRestaurantName())).append("\",")
                    .append("\"description\":\"")
                    .append(escapeJson(food.getDescription())).append("\",")
                    .append("\"price\":").append(food.getPrice()).append(",")
                    .append("\"imageUrl\":\"")
                    .append(escapeJson(food.getImageUrl())).append("\",")
                    .append("\"vegetarian\":").append(food.isVegetarian())
                    .append("}");
            }

            json.append("]}");

            response.getWriter().write(json.toString());

            return;
        }

        // Normal search-results page.
        request.setAttribute("keyword", keyword);
        request.setAttribute("foods", foods);

        request.getRequestDispatcher(
            "/WEB-INF/views/food/search-results.jsp"
        ).forward(request, response);
    }
}
