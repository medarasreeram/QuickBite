
package com.quickbite.service;

import java.util.List;
import java.util.Map;

import com.quickbite.dao.FoodDAO;
import com.quickbite.dao.impl.FoodDAOImpl;
import com.quickbite.model.Cart;
import com.quickbite.model.CartItem;
import com.quickbite.model.Food;

public class CartService implements CartServiceInterface {

    public static final String ADDED = "ADDED";
    public static final String RESTAURANT_MISMATCH = "RESTAURANT_MISMATCH";
    public static final String PRICE_UNAVAILABLE = "PRICE_UNAVAILABLE";
    public static final String FOOD_UNAVAILABLE = "FOOD_UNAVAILABLE";

    private final FoodDAO foodDAO = new FoodDAOImpl();

    @Override
    public String addItem(
            Cart cart,
            long restaurantId,
            long foodId,
            boolean replaceExisting) {

        return addItems(
            cart,
            restaurantId,
            Map.of(foodId, 1),
            replaceExisting
        );
    }

    @Override
    public String addItems(
            Cart cart,
            long restaurantId,
            Map<Long, Integer> selectedItems,
            boolean replaceExisting) {

        if (cart == null || selectedItems == null || selectedItems.isEmpty()) {
            return FOOD_UNAVAILABLE;
        }

        for (Map.Entry<Long, Integer> entry : selectedItems.entrySet()) {
            if (entry.getKey() == null
                    || entry.getValue() == null
                    || entry.getKey() <= 0
                    || entry.getValue() < 1
                    || entry.getValue() > 99) {
                return FOOD_UNAVAILABLE;
            }
        }

        boolean hasExistingItems = !cart.getItems().isEmpty();

        if (hasExistingItems && cart.getRestaurantId() != restaurantId) {
            if (!replaceExisting) {
                return RESTAURANT_MISMATCH;
            }
        }

        List<Food> foods = foodDAO.getFoodsByRestaurant(restaurantId);

        for (Map.Entry<Long, Integer> entry : selectedItems.entrySet()) {

            Food selectedFood = null;

            for (Food food : foods) {
                if (food.getFoodId() == entry.getKey()) {
                    selectedFood = food;
                    break;
                }
            }

            if (selectedFood == null || !selectedFood.isAvailable()) {
                return FOOD_UNAVAILABLE;
            }

            if (selectedFood.getPrice() == null) {
                return PRICE_UNAVAILABLE;
            }

            if (hasExistingItems
                    && cart.getRestaurantId() == restaurantId
                    && !replaceExisting) {

                for (CartItem item : cart.getItems()) {
                    if (item.getFoodId() == entry.getKey()
                            && item.getQuantity() + entry.getValue() > 99) {
                        return FOOD_UNAVAILABLE;
                    }
                }
            }
        }

        if (hasExistingItems && cart.getRestaurantId() != restaurantId) {
            cart.getItems().clear();
        }

        cart.setRestaurantId(restaurantId);

        for (Map.Entry<Long, Integer> entry : selectedItems.entrySet()) {

            Food selectedFood = null;

            for (Food food : foods) {
                if (food.getFoodId() == entry.getKey()) {
                    selectedFood = food;
                    break;
                }
            }

            int quantity = entry.getValue();
            boolean alreadyInCart = false;

            for (CartItem item : cart.getItems()) {
                if (item.getFoodId() == selectedFood.getFoodId()) {
                    item.setQuantity(item.getQuantity() + quantity);
                    alreadyInCart = true;
                    break;
                }
            }

            if (!alreadyInCart) {
                CartItem cartItem = new CartItem();

                cartItem.setFoodId(selectedFood.getFoodId());
                cartItem.setRestaurantId(selectedFood.getRestaurantId());
                cartItem.setFoodName(selectedFood.getFoodName());
                cartItem.setPrice(selectedFood.getPrice());
                cartItem.setImageUrl(selectedFood.getImageUrl());
                cartItem.setQuantity(quantity);

                cart.getItems().add(cartItem);
            }
        }

        return ADDED;
    }

    @Override
    public boolean updateQuantity(
            Cart cart,
            long foodId,
            int quantity) {

        if (cart == null || quantity < 1 || quantity > 99) {
            return false;
        }

        for (CartItem item : cart.getItems()) {
            if (item.getFoodId() == foodId) {
                item.setQuantity(quantity);
                return true;
            }
        }

        return false;
    }

    @Override
    public boolean removeItem(Cart cart, long foodId) {

        if (cart == null) {
            return false;
        }

        return cart.getItems().removeIf(
            item -> item.getFoodId() == foodId
        );
    }
}
