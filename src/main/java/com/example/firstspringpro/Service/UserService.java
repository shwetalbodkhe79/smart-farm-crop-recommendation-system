package com.example.firstspringpro.Service;

import com.example.firstspringpro.Model.User;

public interface UserService {
    User authenticate(String username, String password);
    User register(User user);
}
