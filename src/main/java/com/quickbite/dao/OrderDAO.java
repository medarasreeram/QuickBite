
package com.quickbite.dao;

import java.sql.SQLException;
import java.util.List;

import com.quickbite.model.Order;
import com.quickbite.model.Cart;

public interface OrderDAO {

    long placeOrder(
        long userId,
        Cart cart,
        String deliveryAddressSnapshot
    ) throws SQLException;

    long placeOrder(
        long userId,
        Cart cart,
        String deliveryAddressSnapshot,
        String paymentMethod
    ) throws SQLException;

    List<Order> getOrdersByUserId(long userId) throws SQLException;

    List<Order> getAllOrders() throws SQLException;

    boolean updateOrderStatus(
        long orderId,
        String orderStatus
    ) throws SQLException;

    boolean updatePaymentStatus(
        long orderId,
        String paymentStatus
    ) throws SQLException;
}
