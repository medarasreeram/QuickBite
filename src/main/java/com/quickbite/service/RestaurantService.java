
package com.quickbite.service;

import java.util.List;
import com.quickbite.model.Restaurant;

public interface RestaurantService {

    // Customer operations
    List<Restaurant> getBengaluruRestaurants();

    Restaurant getRestaurantById(long restaurantId);

    // Admin operations
    List<Restaurant> getAllRestaurants();

    boolean addRestaurant(Restaurant restaurant);

    boolean updateRestaurant(Restaurant restaurant);

    boolean updateRestaurantOpenStatus(long restaurantId, boolean isOpen);

    boolean updateRestaurantStatus(long restaurantId, String status);
}
