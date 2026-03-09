package com.flight.service;

import com.flight.dao.UserDAO;
import com.flight.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


@Service
public class UserService {

    @Autowired
    private UserDAO userDAO;


    public boolean registerUser(String email, String password, String role) {
        if (userDAO.emailExists(email)) {
            return false;
        }

        User user = new User();
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        int result = userDAO.insertUser(user);
        return result > 0;
    }

    public User authenticateUser(String email, String password) {
        User user = userDAO.findByEmail(email);

        if (user == null) {
            return null;
        }

        if (user.getPassword().equals(password)) {
            return user;
        }

        return null;
    }
}


