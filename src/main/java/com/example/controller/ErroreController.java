package com.example.controller;

import org.springframework.web.bind.annotation.RequestMapping;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ErroreController {

    @GetMapping("/error403")
    public String accessDenied() {

        return "error403";
    }
}
