
package com.quickbite.service;

import java.sql.SQLException;
import java.util.List;

import com.quickbite.dao.OrderDAO;
import com.quickbite.dao.impl.OrderDAOImpl;
import com.quickbite.model.Cart;
import com.quickbite.model.Order;

public class OrderService implements OrderServiceInterface {

    private final OrderDAO orderDAO;

    public OrderService() {
        this.orderDAO = new OrderDAOImpl();
    }

    @Override
    public long placeOrder(long userId, Cart cart,
            String deliveryAddressSnapshot) throws SQLException {

        return placeOrder(
            userId, cart, deliveryAddressSnapshot, "COD"
        );
    }

    @Override
    public long placeOrder(long userId, Cart cart,
            String deliveryAddressSnapshot, String paymentMethod)
            throws SQLException {

        if (userId <= 0) {
            throw new SQLException("Invalid customer.");
        }

        if (cart == null || cart.getItems() == null ||
                cart.getItems().isEmpty()) {
            throw new SQLException("Your cart is empty.");
        }

        if (deliveryAddressSnapshot == null ||
                deliveryAddressSnapshot.trim().isEmpty()) {
            throw new SQLException("Delivery address is required.");
        }

        if (paymentMethod == null) {
            throw new SQLException("Please select a payment method.");
        }

        String method = paymentMethod.trim().toUpperCase();

        if (!"COD".equals(method) && !"UPI".equals(method)) {
            throw new SQLException("Invalid payment method.");
        }

        return orderDAO.placeOrder(
            userId, cart, deliveryAddressSnapshot, method
        );
    }

    @Override
    public List<Order> getOrdersByUserId(long userId)
            throws SQLException {
        return orderDAO.getOrdersByUserId(userId);
    }

    @Override
    public List<Order> getAllOrders() throws SQLException {
        return orderDAO.getAllOrders();
    }

    @Override
    public boolean updateOrderStatus(long orderId, String orderStatus)
            throws SQLException {
        return orderDAO.updateOrderStatus(orderId, orderStatus);
    }

    @Override
    public boolean updatePaymentStatus(long orderId, String paymentStatus)
            throws SQLException {
        return orderDAO.updatePaymentStatus(orderId, paymentStatus);
    }
}
