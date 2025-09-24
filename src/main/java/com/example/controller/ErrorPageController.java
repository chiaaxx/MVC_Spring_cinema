package com.example.controller;


import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class ErrorPageController {

    @GetMapping("/accessDenied")
    public String accessDenied() {
        return "error/accessDenied";
    }

    @RequestMapping("/erroregenerico")
    public String showErrorPage() {
        return "error/erroregenerico";
    }
    @RequestMapping("/error403")
    public String showError403Page() {
        return "error/accessDenied";
    }


}
