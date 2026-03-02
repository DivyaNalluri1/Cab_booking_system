package com.cab.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {

    // Maps http://localhost:8081/ or http://localhost:8081/index
    @GetMapping({"/", "/index"})
    public String showIndexPage() {
        return "index"; // Looks for WEB-INF/views/index.jsp
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "login"; 
    }

    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    // Maps http://localhost:8081/dashboard
    @GetMapping("/dashboard")
    public String showDashboard() {
        return "user-dashboard"; // Looks for WEB-INF/views/user-dashboard.jsp
    }
}