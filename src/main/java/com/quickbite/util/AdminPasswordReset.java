
package com.quickbite.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Arrays;

import javax.swing.JOptionPane;
import javax.swing.JPasswordField;

public class AdminPasswordReset {

    public static void main(String[] args) {

        JPasswordField passwordField = new JPasswordField();
        JPasswordField confirmField = new JPasswordField();

        Object[] fields = {
            "Enter new admin password:", passwordField,
            "Confirm new admin password:", confirmField
        };

        int result = JOptionPane.showConfirmDialog(
            null,
            fields,
            "QuickBite - Reset Admin Password",
            JOptionPane.OK_CANCEL_OPTION,
            JOptionPane.PLAIN_MESSAGE
        );

        if (result != JOptionPane.OK_OPTION) {
            return;
        }

        char[] passwordChars = passwordField.getPassword();
        char[] confirmChars = confirmField.getPassword();

        passwordField.setText("");
        confirmField.setText("");

        try {
            if (passwordChars.length < 8 || passwordChars.length > 128) {
                showMessage("Password must contain 8 to 128 characters.");
                return;
            }

            if (!Arrays.equals(passwordChars, confirmChars)) {
                showMessage("Passwords do not match.");
                return;
            }

            String password = new String(passwordChars);
            String passwordHash = PasswordUtil.hashPassword(password);

            String sql =
                "UPDATE users SET password_hash = ? "
                + "WHERE user_id = 6 "
                + "AND email = 'admin@gmail.com' "
                + "AND role = 'ADMIN' "
                + "AND status = 'ACTIVE'";

            try (Connection con = DBConnection.getConnection()) {

                if (con == null) {
                    showMessage("Database connection failed.");
                    return;
                }

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setString(1, passwordHash);

                    int rows = ps.executeUpdate();

                    if (rows == 1) {
                        showMessage(
                            "Admin password reset successfully!\n"
                            + "You can now log in using your new password."
                        );
                    } else {
                        showMessage(
                            "Admin account was not updated. "
                            + "Check the user ID, email, role and status."
                        );
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            showMessage("Database error. Check the Eclipse console.");

        } finally {
            Arrays.fill(passwordChars, '\0');
            Arrays.fill(confirmChars, '\0');
        }
    }

    private static void showMessage(String message) {
        JOptionPane.showMessageDialog(
            null,
            message,
            "QuickBite Admin Password Reset",
            JOptionPane.INFORMATION_MESSAGE
        );
    }
}

