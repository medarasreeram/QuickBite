
package com.quickbite.service;

import com.quickbite.model.User;

public interface UserServiceInterface {

    String registerUser(
            String fullName,
            String email,
            String phone,
            String password,
            String confirmPassword
    );

    User loginUser(String email, String password);

    User loginAdmin(String email, String password);
}
