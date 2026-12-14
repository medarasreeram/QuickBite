
package com.quickbite.service;

import com.quickbite.dao.UserDAO;
import com.quickbite.dao.impl.UserDAOImpl;
import com.quickbite.model.User;
import com.quickbite.util.PasswordUtil;

public class UserService implements UserServiceInterface {

    private final UserDAO userDAO = new UserDAOImpl();

    public static final String SUCCESS = "SUCCESS";

    @Override
    public String registerUser(
            String fullName,
            String email,
            String phone,
            String password,
            String confirmPassword) {

        if (fullName == null || fullName.trim().isEmpty()) {
            return "Please enter your full name.";
        }

        if (fullName.trim().length() > 100) {
            return "Full name must not exceed 100 characters.";
        }

        if (email == null || email.trim().isEmpty()) {
            return "Please enter your email.";
        }

        email = email.trim().toLowerCase();

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return "Please enter a valid email address.";
        }

        if (phone == null || phone.trim().isEmpty()) {
            return "Phone number is required.";
        }

        phone = phone.trim();

        if (!phone.matches("^[0-9]{10}$")) {
            return "Enter a valid 10-digit mobile number.";
        }

        if (password == null || password.length() < 8
                || password.length() > 128) {
            return "Password must contain 8 to 128 characters.";
        }

        if (confirmPassword == null
                || !password.equals(confirmPassword)) {
            return "Passwords do not match.";
        }

        if (userDAO.emailExists(email)) {
            return "An account with this email already exists.";
        }

        User user = new User();

        user.setFullName(fullName.trim());
        user.setEmail(email);
        user.setPhone(phone);
        user.setPasswordHash(PasswordUtil.hashPassword(password));
        user.setRole("CUSTOMER");
        user.setStatus("ACTIVE");

        return userDAO.saveUser(user)
                ? SUCCESS
                : "Registration failed. Please try again.";
    }

    @Override
    public User loginUser(String email, String password) {

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {
            return null;
        }

        User user = userDAO.getUserByEmail(
                email.trim().toLowerCase());

        if (user == null) {
            return null;
        }

        boolean passwordValid = PasswordUtil.verifyPassword(
                password,
                user.getPasswordHash());

        if (!"ACTIVE".equals(user.getStatus())
                || !"CUSTOMER".equals(user.getRole())
                || !passwordValid) {
            return null;
        }

        return user;
    }

    @Override
    public User loginAdmin(String email, String password) {

        if (email == null || email.trim().isEmpty()
                || password == null || password.isEmpty()) {
            return null;
        }

        User user = userDAO.getUserByEmail(
                email.trim().toLowerCase());

        if (user == null) {
            return null;
        }

        boolean passwordValid = PasswordUtil.verifyPassword(
                password,
                user.getPasswordHash());

        if (!"ACTIVE".equals(user.getStatus())
                || !"ADMIN".equals(user.getRole())
                || !passwordValid) {
            return null;
        }

        return user;
    }
}
