package com.quickbite.service;

import java.util.List;
import com.quickbite.model.Food;

public interface FoodService {

    // Customer operations
    List<Food> getFoodsByRestaurant(long restaurantId);

    List<Food> searchFoods(String keyword);

    // Admin operations
    List<Food> getAllFoods();

    boolean addFood(Food food);

    boolean updateFood(Food food);

    boolean updateFoodAvailability(long foodId, boolean available);
}