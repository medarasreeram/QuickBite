
package com.quickbite.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminPasswordTest {

    public static void main(String[] args) {

        String sql = "SELECT password_hash FROM users "
                   + "WHERE email = ? AND role = 'ADMIN'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, "admin@quickbite.com");

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    System.out.println("ADMIN ACCOUNT NOT FOUND");
                    return;
                }

                String storedHash = rs.getString("password_hash");

                System.out.println("Hash length: " + storedHash.length());

                System.out.println("Hash format valid: "
                        + storedHash.startsWith("pbkdf2$"));

                boolean result = PasswordUtil.verifyPassword(
                        "admin@123",
                        storedHash
                );

                System.out.println("Password verification: " + result);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
