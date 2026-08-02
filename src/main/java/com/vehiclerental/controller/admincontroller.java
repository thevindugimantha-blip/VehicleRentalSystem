package com.vehiclerental.controller;

import com.vehiclerental.model.Admin;
import com.vehiclerental.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/admin")
@CrossOrigin
public class AdminController {

    @Autowired
    private AdminService adminService;

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Admin admin){

        Admin loggedAdmin =
                adminService.login(admin.getUsername(),
                        admin.getPassword());

        if(loggedAdmin==null){

            return ResponseEntity.badRequest()
                    .body("Invalid username or password");

        }

        return ResponseEntity.ok(loggedAdmin);

    }

}
