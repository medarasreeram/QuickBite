package com.quickbite.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.quickbite.dao.FoodDAO;
import com.quickbite.model.Food;
import com.quickbite.util.DBConnection;

public class FoodDAOImpl implements FoodDAO {

    // CUSTOMER: Get available foods belonging to one restaurant
    @Override
    public List<Food> getFoodsByRestaurant(long restaurantId) {

        List<Food> foods = new ArrayList<>();

        String sql = "SELECT f.*, c.category_name, r.restaurant_name "
                   + "FROM food_items f "
                   + "JOIN restaurants r ON f.restaurant_id = r.restaurant_id "
                   + "LEFT JOIN categories c ON f.category_id = c.category_id "
                   + "WHERE f.restaurant_id = ? "
                   + "AND f.is_available = 1 "
                   + "ORDER BY c.category_name, f.food_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, restaurantId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapFood(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foods;
    }

    // CUSTOMER: Search available foods across all restaurants
    @Override
    public List<Food> searchFoods(String keyword) {

        List<Food> foods = new ArrayList<>();

        if (keyword == null || keyword.trim().isEmpty()) {
            return foods;
        }

        String sql = "SELECT f.*, c.category_name, r.restaurant_name "
                   + "FROM food_items f "
                   + "JOIN restaurants r ON f.restaurant_id = r.restaurant_id "
                   + "LEFT JOIN categories c ON f.category_id = c.category_id "
                   + "WHERE f.is_available = 1 "
                   + "AND f.food_name LIKE ? "
                   + "ORDER BY r.restaurant_name, f.food_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "%" + keyword.trim() + "%");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    foods.add(mapFood(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foods;
    }

    // ADMIN: Get all food items, including unavailable items
    @Override
    public List<Food> getAllFoods() {

        List<Food> foods = new ArrayList<>();

        String sql = "SELECT f.*, c.category_name, r.restaurant_name "
                   + "FROM food_items f "
                   + "JOIN restaurants r ON f.restaurant_id = r.restaurant_id "
                   + "LEFT JOIN categories c ON f.category_id = c.category_id "
                   + "ORDER BY f.food_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                foods.add(mapFood(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return foods;
    }

    // ADMIN: Add a new food item
    @Override
    public boolean addFood(Food food) {

        String sql = "INSERT INTO food_items "
                   + "(restaurant_id, category_id, food_name, description, "
                   + "price, image_url, is_vegetarian, is_available, "
                   + "preparation_minutes) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, food.getRestaurantId());

            if (food.getCategoryId() == null) {
                ps.setNull(2, java.sql.Types.BIGINT);
            } else {
                ps.setLong(2, food.getCategoryId());
            }

            ps.setString(3, food.getFoodName());
            ps.setString(4, food.getDescription());
            ps.setBigDecimal(5, food.getPrice());
            ps.setString(6, food.getImageUrl());
            ps.setBoolean(7, food.isVegetarian());
            ps.setBoolean(8, food.isAvailable());
            ps.setInt(9, food.getPreparationMinutes());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // ADMIN: Update existing food details
    @Override
    public boolean updateFood(Food food) {

        String sql = "UPDATE food_items SET "
                   + "restaurant_id = ?, "
                   + "category_id = ?, "
                   + "food_name = ?, "
                   + "description = ?, "
                   + "price = ?, "
                   + "image_url = ?, "
                   + "is_vegetarian = ?, "
                   + "is_available = ?, "
                   + "preparation_minutes = ? "
                   + "WHERE food_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, food.getRestaurantId());

            if (food.getCategoryId() == null) {
                ps.setNull(2, java.sql.Types.BIGINT);
            } else {
                ps.setLong(2, food.getCategoryId());
            }

            ps.setString(3, food.getFoodName());
            ps.setString(4, food.getDescription());
            ps.setBigDecimal(5, food.getPrice());
            ps.setString(6, food.getImageUrl());
            ps.setBoolean(7, food.isVegetarian());
            ps.setBoolean(8, food.isAvailable());
            ps.setInt(9, food.getPreparationMinutes());
            ps.setLong(10, food.getFoodId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // ADMIN: Change food availability
    @Override
    public boolean updateFoodAvailability(long foodId, boolean available) {

        String sql = "UPDATE food_items "
                   + "SET is_available = ? "
                   + "WHERE food_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setBoolean(1, available);
            ps.setLong(2, foodId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Map database row to Food model
    private Food mapFood(ResultSet rs) throws SQLException {

        Food food = new Food();

        food.setFoodId(rs.getLong("food_id"));
        food.setRestaurantId(rs.getLong("restaurant_id"));

        long categoryId = rs.getLong("category_id");
        food.setCategoryId(
            rs.wasNull() ? null : categoryId
        );

        food.setFoodName(rs.getString("food_name"));
        food.setDescription(rs.getString("description"));
        food.setPrice(rs.getBigDecimal("price"));
        food.setImageUrl(rs.getString("image_url"));
        food.setVegetarian(rs.getBoolean("is_vegetarian"));
        food.setAvailable(rs.getBoolean("is_available"));
        food.setPreparationMinutes(rs.getInt("preparation_minutes"));
        food.setCategoryName(rs.getString("category_name"));
        food.setRestaurantName(rs.getString("restaurant_name"));

        return food;
    }
}