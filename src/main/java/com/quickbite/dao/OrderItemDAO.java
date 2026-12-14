
package com.quickbite.dao;

import java.sql.SQLException;
import java.util.List;

import com.quickbite.model.OrderItem;

public interface OrderItemDAO {

    List<OrderItem> getOrderItemsByOrderId(long orderId) throws SQLException;

}
