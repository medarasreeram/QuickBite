
package com.quickbite.dao;

import com.quickbite.model.User;

public interface UserDAO {

    boolean emailExists(String email);

    boolean saveUser(User user);

    User getUserByEmail(String email);
}
