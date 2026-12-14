
package com.quickbite.controller;

import java.io.IOException;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;

import com.quickbite.model.Cart;
import com.quickbite.service.CartService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private CartService cartService;

    @Override
    public void init() throws ServletException {
        cartService = new CartService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        String ctx = request.getContextPath();
        String action = request.getParameter("action");

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
        }

        try {
            if ("update".equals(action)) {
                long foodId = Long.parseLong(request.getParameter("foodId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                if (foodId <= 0 || quantity < 1 || quantity > 99) {
                    response.sendError(400, "Invalid food ID or quantity.");
                    return;
                }

                if (!cartService.updateQuantity(cart, foodId, quantity)) {
                    response.sendError(404, "Cart item not found.");
                    return;
                }

                session.setAttribute("cart", cart);
                response.sendRedirect(ctx + "/cart");
                return;
            }

            if ("remove".equals(action)) {
                long foodId = Long.parseLong(request.getParameter("foodId"));

                if (foodId <= 0) {
                    response.sendError(400, "Invalid food ID.");
                    return;
                }

                cartService.removeItem(cart, foodId);

                if (cart.getItems().isEmpty()) {
                    cart.setRestaurantId(0);
                }

                session.setAttribute("cart", cart);
                response.sendRedirect(ctx + "/cart");
                return;
            }

            String restaurantValue = request.getParameter("restaurantId");

            String[] foodIds = request.getParameterValues("foodId");
            String[] quantities = request.getParameterValues("quantity");

            System.out.println("\n========== QUICKBITE CART DEBUG ==========");
            System.out.println("Request URI: " + request.getRequestURI());
            System.out.println("Restaurant ID: " + restaurantValue);
            System.out.println("Food IDs: " + Arrays.toString(foodIds));
            System.out.println("Quantities: " + Arrays.toString(quantities));
            System.out.println("Existing cart items: " + cart.getItems().size());

            if (restaurantValue == null || restaurantValue.isBlank()) {
                System.out.println("ERROR: Restaurant ID missing.");
                response.sendError(400, "Restaurant ID is required.");
                return;
            }

            long restaurantId = Long.parseLong(restaurantValue);

            if (restaurantId <= 0) {
                response.sendError(400, "Invalid restaurant ID.");
                return;
            }

            if (foodIds == null || quantities == null
                    || foodIds.length == 0
                    || foodIds.length != quantities.length) {

                System.out.println("ERROR: Food ID and quantity arrays are missing or mismatched.");
                response.sendError(400, "Please select at least one food item.");
                return;
            }

            Map<Long, Integer> selectedItems = new LinkedHashMap<>();

            for (int i = 0; i < foodIds.length; i++) {

                long foodId = Long.parseLong(foodIds[i]);
                int quantity = Integer.parseInt(quantities[i]);

                if (foodId <= 0 || quantity < 1 || quantity > 99) {
                    response.sendError(400, "Invalid food item or quantity.");
                    return;
                }

                int combined = selectedItems.getOrDefault(foodId, 0) + quantity;

                if (combined > 99) {
                    response.sendError(400, "Maximum quantity is 99.");
                    return;
                }

                selectedItems.put(foodId, combined);
            }

            boolean replaceExisting =
                    "true".equalsIgnoreCase(request.getParameter("confirmReplace"));

            System.out.println("Selected items: " + selectedItems);
            System.out.println("Calling CartService...");

            String result = cartService.addItems(
                    cart, restaurantId, selectedItems, replaceExisting
            );

            System.out.println("CartService result: " + result);

            if (CartService.ADDED.equals(result)) {

                session.setAttribute("cart", cart);

                session.removeAttribute("pendingRestaurantId");
                session.removeAttribute("pendingFoodId");
                session.removeAttribute("pendingItems");

                System.out.println("SUCCESS: Items added.");
                System.out.println("Cart item count: " + cart.getTotalItems());
                System.out.println("Cart amount: " + cart.getTotalAmount());
                System.out.println("===========================================\n");

                response.sendRedirect(ctx + "/cart");
                return;
            }

            if (CartService.RESTAURANT_MISMATCH.equals(result)) {

                session.setAttribute("pendingRestaurantId", restaurantId);
                session.setAttribute("pendingItems", selectedItems);

                response.sendRedirect(ctx + "/cart?action=confirm");
                return;
            }

            if (CartService.PRICE_UNAVAILABLE.equals(result)) {
                response.sendError(409, "The price of one or more selected food items is unavailable.");
                return;
            }

            if (CartService.FOOD_UNAVAILABLE.equals(result)) {
                response.sendError(404, "One or more selected food items are unavailable.");
                return;
            }

            response.sendError(400, "Unable to add selected food items.");

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendError(400, "Invalid numeric input.");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "An error occurred while processing your cart.");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String ctx = request.getContextPath();

        if ("true".equals(request.getParameter("cancelReplace"))) {
            HttpSession session = request.getSession(false);

            if (session != null) {
                session.removeAttribute("pendingRestaurantId");
                session.removeAttribute("pendingFoodId");
                session.removeAttribute("pendingItems");
            }

            response.sendRedirect(ctx + "/cart");
            return;
        }

        if ("confirm".equals(request.getParameter("action"))) {
            request.getRequestDispatcher(
                "/WEB-INF/views/cart/confirm-restaurant.jsp"
            ).forward(request, response);
            return;
        }

        request.getRequestDispatcher(
            "/WEB-INF/views/cart/cart.jsp"
        ).forward(request, response);
    }
}
