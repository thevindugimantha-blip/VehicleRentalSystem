package com.vehiclerental.controller;

import com.vehiclerental.model.User;
import com.vehiclerental.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/users")
@CrossOrigin
public class UserController {

    @Autowired
    private UserService userService;

    @PostMapping("/register")
    public ResponseEntity<String> register(@RequestBody User user) {

        try {

            userService.registerUser(user);

            return ResponseEntity.ok("Registration successful");

        } catch (RuntimeException e) {

            return ResponseEntity.badRequest().body(e.getMessage());

        }

    }
    
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody User loginUser) {

    User user = userService.login(loginUser.getPhone(), loginUser.getPassword());

    if (user == null) {
        return ResponseEntity.badRequest().body("Invalid phone number or password.");
    }

    return ResponseEntity.ok(user);
    }

    @GetMapping("/{phone}")
    public ResponseEntity<User> getUserByPhone(@PathVariable String phone){

    User user = userService.findByPhone(phone);

    if(user == null){
        return ResponseEntity.notFound().build();
    }

    return ResponseEntity.ok(user);
    }
}
