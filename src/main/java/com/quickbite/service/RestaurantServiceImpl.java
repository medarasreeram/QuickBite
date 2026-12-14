
package com.quickbite.service;

import java.util.List;

import com.quickbite.dao.RestaurantDAO;
import com.quickbite.dao.impl.RestaurantDAOImpl;
import com.quickbite.model.Restaurant;
import com.quickbite.service.RestaurantService;

public class RestaurantServiceImpl implements RestaurantService {

    private final RestaurantDAO restaurantDAO;

    public RestaurantServiceImpl() {
        this.restaurantDAO = new RestaurantDAOImpl();
    }

    @Override
    public List<Restaurant> getBengaluruRestaurants() {
        return restaurantDAO.getBengaluruRestaurants();
    }

    @Override
    public Restaurant getRestaurantById(long restaurantId) {
        return restaurantDAO.getRestaurantById(restaurantId);
    }

    @Override
    public List<Restaurant> getAllRestaurants() {
        return restaurantDAO.getAllRestaurants();
    }

    @Override
    public boolean addRestaurant(Restaurant restaurant) {
        return restaurantDAO.addRestaurant(restaurant);
    }

    @Override
    public boolean updateRestaurant(Restaurant restaurant) {
        return restaurantDAO.updateRestaurant(restaurant);
    }

    @Override
    public boolean updateRestaurantOpenStatus(long restaurantId, boolean isOpen) {
        return restaurantDAO.updateRestaurantOpenStatus(restaurantId, isOpen);
    }

    @Override
    public boolean updateRestaurantStatus(long restaurantId, String status) {
        return restaurantDAO.updateRestaurantStatus(restaurantId, status);
    }
}
