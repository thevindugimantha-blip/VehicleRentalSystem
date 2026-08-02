package com.vehiclerental.controller;

import com.vehiclerental.service.VehicleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @Autowired
    private VehicleService vehicleService;

    @GetMapping("/")
    public String home(Model model) {

        model.addAttribute("vehicles",
                vehicleService.getAllVehicles());

        return "goride";
    }
}
