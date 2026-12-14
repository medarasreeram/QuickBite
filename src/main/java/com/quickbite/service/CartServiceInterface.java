
package com.quickbite.service;

import java.util.Map;

import com.quickbite.model.Cart;

public interface CartServiceInterface {

    String addItem(
        Cart cart,
        long restaurantId,
        long foodId,
        boolean replaceExisting
    );

    String addItems(
        Cart cart,
        long restaurantId,
        Map<Long, Integer> selectedItems,
        boolean replaceExisting
    );

    boolean updateQuantity(
        Cart cart,
        long foodId,
        int quantity
    );

    boolean removeItem(
        Cart cart,
        long foodId
    );
}
