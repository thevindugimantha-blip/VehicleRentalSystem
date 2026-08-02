package com.vehiclerental.service;

import com.vehiclerental.model.Admin;
import com.vehiclerental.repository.AdminRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class AdminService {

    @Autowired
    private AdminRepository adminRepository;

    public Admin login(String username,String password){

        Optional<Admin> admin = adminRepository.findByUsername(username);

        if(admin.isPresent() &&
                admin.get().getPassword().equals(password)){

            return admin.get();

        }

        return null;
    }

}
