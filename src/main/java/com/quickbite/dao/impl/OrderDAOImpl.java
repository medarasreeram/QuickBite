
package com.quickbite.dao.impl;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.quickbite.dao.OrderDAO;
import com.quickbite.model.Cart;
import com.quickbite.model.CartItem;
import com.quickbite.model.Order;
import com.quickbite.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {

    // Backward compatibility: existing calls continue to use COD.
    @Override
    public long placeOrder(long userId, Cart cart,
            String deliveryAddressSnapshot) throws SQLException {

        return placeOrder(userId, cart, deliveryAddressSnapshot, "COD");
    }

    // New method supporting COD and simulated UPI.
    public long placeOrder(long userId, Cart cart,
            String deliveryAddressSnapshot, String paymentMethod)
            throws SQLException {

        if (cart == null || cart.getItems() == null ||
                cart.getItems().isEmpty()) {
            throw new SQLException("Your cart is empty.");
        }

        if (paymentMethod == null) {
            throw new SQLException("Please select a payment method.");
        }

        String method = paymentMethod.trim().toUpperCase();

        if (!"COD".equals(method) && !"UPI".equals(method)) {
            throw new SQLException("Invalid payment method.");
        }

        Connection con = DBConnection.getConnection();

        if (con == null) {
            throw new SQLException("Unable to connect to database.");
        }

        boolean oldAutoCommit = con.getAutoCommit();

        try {
            con.setAutoCommit(false);

            long restaurantId = cart.getRestaurantId();
            BigDecimal subtotal = BigDecimal.ZERO;

            String foodSql =
                "SELECT price, is_available FROM food_items " +
                "WHERE food_id = ? AND restaurant_id = ? FOR UPDATE";

            try (PreparedStatement ps = con.prepareStatement(foodSql)) {

                for (CartItem item : cart.getItems()) {

                    if (item.getQuantity() <= 0 ||
                            item.getQuantity() > 99) {
                        throw new SQLException("Invalid food quantity.");
                    }

                    if (item.getRestaurantId() != restaurantId) {
                        throw new SQLException(
                            "Your cart contains food from different restaurants."
                        );
                    }

                    ps.setLong(1, item.getFoodId());
                    ps.setLong(2, restaurantId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            throw new SQLException(
                                "A food item is no longer available."
                            );
                        }

                        BigDecimal currentPrice = rs.getBigDecimal("price");
                        boolean available = rs.getBoolean("is_available");

                        if (!available || currentPrice == null ||
                                currentPrice.compareTo(BigDecimal.ZERO) < 0) {
                            throw new SQLException(
                                "A food item is unavailable or has no valid price."
                            );
                        }

                        item.setPrice(currentPrice);

                        subtotal = subtotal.add(
                            currentPrice.multiply(
                                BigDecimal.valueOf(item.getQuantity())
                            )
                        );
                    }
                }
            }

            BigDecimal deliveryFee = BigDecimal.ZERO;
            BigDecimal taxAmount = BigDecimal.ZERO;
            BigDecimal discountAmount = BigDecimal.ZERO;

            BigDecimal totalAmount = subtotal
                .add(deliveryFee)
                .add(taxAmount)
                .subtract(discountAmount);

            // COD remains PENDING. Demo UPI is immediately PAID.
            String initialPaymentStatus =
                "UPI".equals(method) ? "PAID" : "PENDING";

            String orderSql =
                "INSERT INTO orders " +
                "(user_id, restaurant_id, address_id, coupon_id, " +
                "subtotal, delivery_fee, tax_amount, discount_amount, " +
                "total_amount, order_status, payment_status, " +
                "delivery_address_snapshot) " +
                "VALUES (?, ?, NULL, NULL, ?, ?, ?, ?, ?, 'PLACED', ?, ?)";

            long orderId;

            try (PreparedStatement ps = con.prepareStatement(
                    orderSql, Statement.RETURN_GENERATED_KEYS)) {

                ps.setLong(1, userId);
                ps.setLong(2, restaurantId);
                ps.setBigDecimal(3, subtotal);
                ps.setBigDecimal(4, deliveryFee);
                ps.setBigDecimal(5, taxAmount);
                ps.setBigDecimal(6, discountAmount);
                ps.setBigDecimal(7, totalAmount);
                ps.setString(8, initialPaymentStatus);
                ps.setString(9, deliveryAddressSnapshot);

                ps.executeUpdate();

                try (ResultSet keys = ps.getGeneratedKeys()) {

                    if (!keys.next()) {
                        throw new SQLException("Order ID was not generated.");
                    }

                    orderId = keys.getLong(1);
                }
            }

            String itemSql =
                "INSERT INTO order_items " +
                "(order_id, food_id, food_name, unit_price, quantity, line_total) " +
                "SELECT ?, food_id, food_name, ?, ?, ? " +
                "FROM food_items WHERE food_id = ? " +
                "AND restaurant_id = ? AND is_available = 1";

            try (PreparedStatement ps = con.prepareStatement(itemSql)) {

                for (CartItem item : cart.getItems()) {

                    BigDecimal lineTotal = item.getPrice().multiply(
                        BigDecimal.valueOf(item.getQuantity())
                    );

                    ps.setLong(1, orderId);
                    ps.setBigDecimal(2, item.getPrice());
                    ps.setInt(3, item.getQuantity());
                    ps.setBigDecimal(4, lineTotal);
                    ps.setLong(5, item.getFoodId());
                    ps.setLong(6, restaurantId);

                    if (ps.executeUpdate() != 1) {
                        throw new SQLException(
                            "Unable to save an order item."
                        );
                    }
                }
            }

            // Simulated UPI: no gateway and no real money transfer.
            String transactionId = "UPI".equals(method)
                ? "DEMO-UPI-" + orderId
                : null;

            String paymentSql =
                "INSERT INTO payments " +
                "(order_id, payment_method, transaction_id, amount, " +
                "payment_status, paid_at) " +
                "VALUES (?, ?, ?, ?, ?, " +
                "CASE WHEN ? = 'UPI' THEN CURRENT_TIMESTAMP ELSE NULL END)";

            try (PreparedStatement ps = con.prepareStatement(paymentSql)) {

                ps.setLong(1, orderId);
                ps.setString(2, method);
                ps.setString(3, transactionId);
                ps.setBigDecimal(4, totalAmount);
                ps.setString(5, initialPaymentStatus);
                ps.setString(6, method);

                ps.executeUpdate();
            }

            String deliverySql =
                "INSERT INTO deliveries (order_id, delivery_status) " +
                "VALUES (?, 'WAITING')";

            try (PreparedStatement ps = con.prepareStatement(deliverySql)) {
                ps.setLong(1, orderId);
                ps.executeUpdate();
            }

            con.commit();
            return orderId;

        } catch (SQLException | RuntimeException e) {

            try {
                con.rollback();
            } catch (SQLException rollbackError) {
                e.addSuppressed(rollbackError);
            }

            throw e;

        } finally {

            try {
                con.setAutoCommit(oldAutoCommit);
            } finally {
                con.close();
            }
        }
    }

    @Override
    public List<Order> getOrdersByUserId(long userId)
            throws SQLException {

        List<Order> orders = new ArrayList<>();

        String sql =
            "SELECT o.order_id, o.user_id, o.restaurant_id, " +
            "r.restaurant_name, o.subtotal, o.delivery_fee, " +
            "o.tax_amount, o.discount_amount, o.total_amount, " +
            "o.order_status, o.payment_status, " +
            "p.payment_method, d.delivery_status, " +
            "o.delivery_address_snapshot, o.placed_at " +
            "FROM orders o " +
            "JOIN restaurants r ON o.restaurant_id = r.restaurant_id " +
            "LEFT JOIN payments p ON o.order_id = p.order_id " +
            "LEFT JOIN deliveries d ON o.order_id = d.order_id " +
            "WHERE o.user_id = ? ORDER BY o.placed_at DESC";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Unable to connect to database.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setLong(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {
                        orders.add(mapOrder(rs));
                    }
                }
            }
        }

        return orders;
    }

    @Override
    public List<Order> getAllOrders() throws SQLException {

        List<Order> orders = new ArrayList<>();

        String sql =
            "SELECT o.order_id, o.user_id, o.restaurant_id, " +
            "u.full_name AS customer_name, u.email AS customer_email, " +
            "u.phone AS customer_phone, r.restaurant_name, " +
            "o.subtotal, o.delivery_fee, o.tax_amount, " +
            "o.discount_amount, o.total_amount, " +
            "o.order_status, o.payment_status, " +
            "p.payment_method, d.delivery_status, " +
            "o.delivery_address_snapshot, o.placed_at " +
            "FROM orders o " +
            "JOIN users u ON o.user_id = u.user_id " +
            "JOIN restaurants r ON o.restaurant_id = r.restaurant_id " +
            "LEFT JOIN payments p ON o.order_id = p.order_id " +
            "LEFT JOIN deliveries d ON o.order_id = d.order_id " +
            "ORDER BY o.placed_at DESC";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Unable to connect to database.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Order order = mapOrder(rs);

                    order.setCustomerName(rs.getString("customer_name"));
                    order.setCustomerEmail(rs.getString("customer_email"));
                    order.setCustomerPhone(rs.getString("customer_phone"));

                    orders.add(order);
                }
            }
        }

        return orders;
    }

    @Override
    public boolean updateOrderStatus(long orderId, String orderStatus)
            throws SQLException {

        if (orderId <= 0 || orderStatus == null) {
            throw new SQLException("Invalid order details.");
        }

        String normalizedStatus = orderStatus.trim().toUpperCase();

        String orderSql =
            "UPDATE orders SET order_status = ? WHERE order_id = ?";

        String deliverySql =
            "UPDATE deliveries SET delivery_status = 'DELIVERED' " +
            "WHERE order_id = ?";

        String paymentSql =
            "UPDATE payments SET payment_status = 'PAID', " +
            "paid_at = CURRENT_TIMESTAMP " +
            "WHERE order_id = ? AND UPPER(payment_method) = 'COD' " +
            "AND UPPER(payment_status) = 'PENDING'";

        String orderPaymentSql =
            "UPDATE orders SET payment_status = 'PAID' " +
            "WHERE order_id = ? AND EXISTS (" +
            "SELECT 1 FROM payments p WHERE p.order_id = orders.order_id " +
            "AND UPPER(p.payment_method) = 'COD' " +
            "AND UPPER(p.payment_status) = 'PAID')";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Unable to connect to database.");
            }

            boolean oldAutoCommit = con.getAutoCommit();

            try {
                con.setAutoCommit(false);

                try (PreparedStatement ps = con.prepareStatement(orderSql)) {
                    ps.setString(1, normalizedStatus);
                    ps.setLong(2, orderId);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return false;
                    }
                }

                if ("DELIVERED".equals(normalizedStatus)) {

                    try (PreparedStatement ps =
                            con.prepareStatement(deliverySql)) {
                        ps.setLong(1, orderId);
                        ps.executeUpdate();
                    }

                    // Only pending COD payments become PAID on delivery.
                    try (PreparedStatement ps =
                            con.prepareStatement(paymentSql)) {
                        ps.setLong(1, orderId);
                        ps.executeUpdate();
                    }

                    try (PreparedStatement ps =
                            con.prepareStatement(orderPaymentSql)) {
                        ps.setLong(1, orderId);
                        ps.executeUpdate();
                    }
                }

                con.commit();
                return true;

            } catch (SQLException | RuntimeException e) {

                try {
                    con.rollback();
                } catch (SQLException rollbackError) {
                    e.addSuppressed(rollbackError);
                }

                throw e;

            } finally {
                con.setAutoCommit(oldAutoCommit);
            }
        }
    }

    // COD manual payment update remains restricted to delivered orders.
    @Override
    public boolean updatePaymentStatus(long orderId, String paymentStatus)
            throws SQLException {

        if (orderId <= 0 || paymentStatus == null ||
                !"PAID".equalsIgnoreCase(paymentStatus.trim())) {
            throw new SQLException("Invalid payment update.");
        }

        String sql =
            "UPDATE payments p " +
            "JOIN orders o ON p.order_id = o.order_id " +
            "SET p.payment_status = 'PAID', " +
            "p.paid_at = CURRENT_TIMESTAMP, " +
            "o.payment_status = 'PAID' " +
            "WHERE p.order_id = ? " +
            "AND UPPER(p.payment_method) = 'COD' " +
            "AND UPPER(o.order_status) = 'DELIVERED' " +
            "AND UPPER(p.payment_status) = 'PENDING'";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Unable to connect to database.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setLong(1, orderId);
                return ps.executeUpdate() > 0;
            }
        }
    }

    private Order mapOrder(ResultSet rs) throws SQLException {

        Order order = new Order();

        order.setOrderId(rs.getLong("order_id"));
        order.setUserId(rs.getLong("user_id"));
        order.setRestaurantId(rs.getLong("restaurant_id"));
        order.setRestaurantName(rs.getString("restaurant_name"));
        order.setSubtotal(rs.getBigDecimal("subtotal"));
        order.setDeliveryFee(rs.getBigDecimal("delivery_fee"));
        order.setTaxAmount(rs.getBigDecimal("tax_amount"));
        order.setDiscountAmount(rs.getBigDecimal("discount_amount"));
        order.setTotalAmount(rs.getBigDecimal("total_amount"));
        order.setOrderStatus(rs.getString("order_status"));
        order.setPaymentStatus(rs.getString("payment_status"));
        order.setPaymentMethod(rs.getString("payment_method"));
        order.setDeliveryStatus(rs.getString("delivery_status"));
        order.setDeliveryAddressSnapshot(
            rs.getString("delivery_address_snapshot")
        );
        order.setPlacedAt(rs.getTimestamp("placed_at"));

        return order;
    }
}
