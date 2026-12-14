package com.quickbite.dao;

import java.util.List;
import com.quickbite.model.Food;

public interface FoodDAO {

    // Customer menu
    List<Food> getFoodsByRestaurant(long restaurantId);

    // Customer food search
    List<Food> searchFoods(String keyword);

    // Admin food management
    List<Food> getAllFoods();

    boolean addFood(Food food);

    boolean updateFood(Food food);

    boolean updateFoodAvailability(long foodId, boolean available);

}