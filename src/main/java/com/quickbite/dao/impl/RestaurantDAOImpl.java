
package com.quickbite.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.quickbite.dao.RestaurantDAO;
import com.quickbite.model.Restaurant;
import com.quickbite.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

    @Override
    public List<Restaurant> getBengaluruRestaurants() {
        List<Restaurant> restaurants = new ArrayList<>();

        String sql = "SELECT * FROM restaurants "
                   + "WHERE city = ? AND status = ? "
                   + "ORDER BY restaurant_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "Bengaluru");
            ps.setString(2, "ACTIVE");

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    restaurants.add(mapRestaurant(rs));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }

    @Override
    public Restaurant getRestaurantById(long restaurantId) {
        String sql = "SELECT * FROM restaurants WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, restaurantId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRestaurant(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        List<Restaurant> restaurants = new ArrayList<>();

        String sql = "SELECT * FROM restaurants ORDER BY restaurant_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                restaurants.add(mapRestaurant(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurants;
    }

    @Override
    public boolean addRestaurant(Restaurant restaurant) {
        String sql = "INSERT INTO restaurants "
                   + "(owner_user_id, restaurant_name, description, address, "
                   + "city, image_url, rating, estimated_delivery_minutes, "
                   + "minimum_order_amount, is_open, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (restaurant.getOwnerUserId() == null) {
                ps.setNull(1, java.sql.Types.BIGINT);
            } else {
                ps.setLong(1, restaurant.getOwnerUserId());
            }

            ps.setString(2, restaurant.getRestaurantName());
            ps.setString(3, restaurant.getDescription());
            ps.setString(4, restaurant.getAddress());
            ps.setString(5, restaurant.getCity());
            ps.setString(6, restaurant.getImageUrl());
            ps.setBigDecimal(7, restaurant.getRating());
            ps.setInt(8, restaurant.getEstimatedDeliveryMinutes());
            ps.setBigDecimal(9, restaurant.getMinimumOrderAmount());
            ps.setBoolean(10, restaurant.isOpen());
            ps.setString(11, restaurant.getStatus());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateRestaurant(Restaurant restaurant) {
        String sql = "UPDATE restaurants SET "
                   + "restaurant_name = ?, description = ?, address = ?, "
                   + "city = ?, image_url = ?, rating = ?, "
                   + "estimated_delivery_minutes = ?, minimum_order_amount = ? "
                   + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, restaurant.getRestaurantName());
            ps.setString(2, restaurant.getDescription());
            ps.setString(3, restaurant.getAddress());
            ps.setString(4, restaurant.getCity());
            ps.setString(5, restaurant.getImageUrl());
            ps.setBigDecimal(6, restaurant.getRating());
            ps.setInt(7, restaurant.getEstimatedDeliveryMinutes());
            ps.setBigDecimal(8, restaurant.getMinimumOrderAmount());
            ps.setLong(9, restaurant.getRestaurantId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateRestaurantOpenStatus(long restaurantId, boolean isOpen) {
        String sql = "UPDATE restaurants SET is_open = ? "
                   + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setBoolean(1, isOpen);
            ps.setLong(2, restaurantId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean updateRestaurantStatus(long restaurantId, String status) {
        String sql = "UPDATE restaurants SET status = ? "
                   + "WHERE restaurant_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setLong(2, restaurantId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    private Restaurant mapRestaurant(ResultSet rs)
            throws java.sql.SQLException {

        Restaurant restaurant = new Restaurant();

        restaurant.setRestaurantId(rs.getLong("restaurant_id"));

        long ownerId = rs.getLong("owner_user_id");
        restaurant.setOwnerUserId(rs.wasNull() ? null : ownerId);

        restaurant.setRestaurantName(rs.getString("restaurant_name"));
        restaurant.setDescription(rs.getString("description"));
        restaurant.setAddress(rs.getString("address"));
        restaurant.setCity(rs.getString("city"));
        restaurant.setImageUrl(rs.getString("image_url"));
        restaurant.setRating(rs.getBigDecimal("rating"));
        restaurant.setEstimatedDeliveryMinutes(
                rs.getInt("estimated_delivery_minutes"));
        restaurant.setMinimumOrderAmount(
                rs.getBigDecimal("minimum_order_amount"));
        restaurant.setOpen(rs.getBoolean("is_open"));
        restaurant.setStatus(rs.getString("status"));

        return restaurant;
    }
}
