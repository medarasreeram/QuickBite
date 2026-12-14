
package com.quickbite.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.quickbite.dao.OrderItemDAO;
import com.quickbite.model.OrderItem;
import com.quickbite.util.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

    @Override
    public List<OrderItem> getOrderItemsByOrderId(long orderId)
            throws SQLException {

        List<OrderItem> items = new ArrayList<>();

        String sql = "SELECT order_item_id, order_id, food_id, " +
                     "food_name, unit_price, quantity, line_total " +
                     "FROM order_items " +
                     "WHERE order_id = ? " +
                     "ORDER BY order_item_id ASC";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setLong(1, orderId);

            try (ResultSet resultSet = statement.executeQuery()) {

                while (resultSet.next()) {

                    OrderItem item = new OrderItem();

                    item.setOrderItemId(
                        resultSet.getLong("order_item_id")
                    );

                    item.setOrderId(
                        resultSet.getLong("order_id")
                    );

                    long foodId = resultSet.getLong("food_id");

                    if (resultSet.wasNull()) {
                        item.setFoodId(null);
                    } else {
                        item.setFoodId(foodId);
                    }

                    item.setFoodName(
                        resultSet.getString("food_name")
                    );

                    item.setUnitPrice(
                        resultSet.getBigDecimal("unit_price")
                    );

                    item.setQuantity(
                        resultSet.getInt("quantity")
                    );

                    item.setLineTotal(
                        resultSet.getBigDecimal("line_total")
                    );

                    items.add(item);
                }
            }
        }

        return items;
    }
}
