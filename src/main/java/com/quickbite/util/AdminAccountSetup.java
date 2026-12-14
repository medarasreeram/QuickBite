
package com.quickbite.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.swing.JPasswordField;
import javax.swing.JOptionPane;
import javax.swing.JTextField;

import com.quickbite.util.DBConnection;

public class AdminAccountSetup {

    public static void main(String[] args) {

        JTextField nameField = new JTextField();
        JTextField emailField = new JTextField();
        JTextField phoneField = new JTextField();
        JPasswordField passwordField = new JPasswordField();

        Object[] fields = {
            "Admin Full Name:", nameField,
            "Admin Email:", emailField,
            "Admin Phone (10 digits):", phoneField,
            "Admin Password (minimum 8 characters):", passwordField
        };

        int result = JOptionPane.showConfirmDialog(
            null,
            fields,
            "QuickBite - Create First Admin",
            JOptionPane.OK_CANCEL_OPTION,
            JOptionPane.PLAIN_MESSAGE
        );

        if (result != JOptionPane.OK_OPTION) {
            return;
        }

        String name = nameField.getText().trim();
        String email = emailField.getText().trim().toLowerCase();
        String phone = phoneField.getText().trim();
        char[] passwordChars = passwordField.getPassword();
        String password = new String(passwordChars);

        java.util.Arrays.fill(passwordChars, '\0');
        passwordField.setText("");

        if (name.isEmpty() || name.length() > 100) {
            showMessage("Enter a valid admin name.");
            return;
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            showMessage("Enter a valid email address.");
            return;
        }

        if (!phone.matches("^[0-9]{10}$")) {
            showMessage("Enter a valid 10-digit phone number.");
            return;
        }

        if (password.length() < 8 || password.length() > 128) {
            showMessage("Password must contain 8 to 128 characters.");
            return;
        }

        String checkSql =
            "SELECT user_id FROM users WHERE email = ? OR phone = ?";

        String insertSql =
            "INSERT INTO users "
            + "(full_name, email, phone, password_hash, role, status) "
            + "VALUES (?, ?, ?, ?, 'ADMIN', 'ACTIVE')";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                showMessage("Database connection failed.");
                return;
            }

            try (PreparedStatement check =
                    con.prepareStatement(checkSql)) {

                check.setString(1, email);
                check.setString(2, phone);

                try (ResultSet rs = check.executeQuery()) {
                    if (rs.next()) {
                        showMessage(
                            "This email or phone number already exists."
                        );
                        return;
                    }
                }
            }

            String passwordHash = PasswordUtil.hashPassword(password);

            try (PreparedStatement insert =
                    con.prepareStatement(insertSql)) {

                insert.setString(1, name);
                insert.setString(2, email);
                insert.setString(3, phone);
                insert.setString(4, passwordHash);

                int rows = insert.executeUpdate();

                if (rows == 1) {
                    showMessage(
                        "Admin account created successfully!\n\n"
                        + "Email: " + email
                        + "\nRole: ADMIN"
                        + "\nStatus: ACTIVE"
                        + "\n\nYou can now log in at /admin/login"
                    );
                } else {
                    showMessage("Admin account creation failed.");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            showMessage(
                "Database error while creating admin account. "
                + "Check the Eclipse console."
            );
        } finally {
            password = null;
        }
    }

    private static void showMessage(String message) {
        JOptionPane.showMessageDialog(
            null,
            message,
            "QuickBite Admin Setup",
            JOptionPane.INFORMATION_MESSAGE
        );
    }
}
