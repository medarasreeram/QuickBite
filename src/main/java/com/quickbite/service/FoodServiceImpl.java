package com.quickbite.service;

import java.util.List;

import com.quickbite.dao.FoodDAO;
import com.quickbite.dao.impl.FoodDAOImpl;
import com.quickbite.model.Food;

public class FoodServiceImpl implements FoodService {

    private final FoodDAO foodDAO;

    public FoodServiceImpl() {
        this.foodDAO = new FoodDAOImpl();
    }

    // Customer: Get restaurant menu
    @Override
    public List<Food> getFoodsByRestaurant(long restaurantId) {
        return foodDAO.getFoodsByRestaurant(restaurantId);
    }

    // Customer: Search food
    @Override
    public List<Food> searchFoods(String keyword) {
        return foodDAO.searchFoods(keyword);
    }

    // Admin: Get all food items
    @Override
    public List<Food> getAllFoods() {
        return foodDAO.getAllFoods();
    }

    // Admin: Add food
    @Override
    public boolean addFood(Food food) {
        return foodDAO.addFood(food);
    }

    // Admin: Update food
    @Override
    public boolean updateFood(Food food) {
        return foodDAO.updateFood(food);
    }

    // Admin: Update food availability
    @Override
    public boolean updateFoodAvailability(long foodId, boolean available) {
        return foodDAO.updateFoodAvailability(foodId, available);
    }
}