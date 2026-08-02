package com.vehiclerental.service;

import com.vehiclerental.model.User;
import com.vehiclerental.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    public User registerUser(User user) {

        if (userRepository.findByEmail(user.getEmail()).isPresent()) {
            throw new RuntimeException("Email already exists.");
        }

        if (userRepository.findByPhone(user.getPhone()).isPresent()) {
            throw new RuntimeException("Phone number already exists.");
        }
        user.setRole("CUSTOMER");

        return userRepository.save(user);
    }

    public User login(String phone, String password) {

        Optional<User> user = userRepository.findByPhone(phone);

        if (user.isPresent() &&
                user.get().getPassword().equals(password)) {

            return user.get();
        }

        return null;
    }

    public User findByPhone(String phone){
    return userRepository.findByPhone(phone).orElse(null);
    }
}
