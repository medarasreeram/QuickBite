
package com.quickbite.service;

import java.sql.SQLException;
import java.util.List;

import com.quickbite.model.OrderItem;

public interface OrderItemServiceInterface {

    List<OrderItem> getOrderItemsByOrderId(long orderId)
            throws SQLException;

}
