package com.example.firstspringpro.Service;

import org.springframework.stereotype.Service;
import com.example.firstspringpro.Model.User;
import com.example.firstspringpro.Repository.UserRepository;

@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;

    public UserServiceImpl(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public User authenticate(String username, String password) {
        User user = userRepository.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }




    @Override
    public User register(User user) {

        // Check if username already exists
        User existing = userRepository.findByUsername(user.getUsername());
        if (existing != null) {
            return null; // username already exists
        }

        return userRepository.save(user);
    }
}
