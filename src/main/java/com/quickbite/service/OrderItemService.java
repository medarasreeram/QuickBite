
package com.quickbite.service;

import java.sql.SQLException;
import java.util.List;

import com.quickbite.dao.OrderItemDAO;
import com.quickbite.dao.impl.OrderItemDAOImpl;
import com.quickbite.model.OrderItem;

public class OrderItemService implements OrderItemServiceInterface {

    private final OrderItemDAO orderItemDAO = new OrderItemDAOImpl();

    @Override
    public List<OrderItem> getOrderItemsByOrderId(long orderId)
            throws SQLException {

        if (orderId <= 0) {
            throw new IllegalArgumentException("Invalid order ID.");
        }

        return orderItemDAO.getOrderItemsByOrderId(orderId);
    }
}
