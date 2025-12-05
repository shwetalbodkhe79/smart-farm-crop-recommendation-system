package com.example.firstspringpro.Repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.example.firstspringpro.Model.User;

public interface UserRepository extends JpaRepository<User, Long> {
    User findByUsername(String username);
}
