package com.example.controller;

import com.example.model.Post;
import com.example.service.PostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import com.example.service.UtenteService;


import java.util.List;
import java.util.stream.Collectors;

import org.springframework.web.bind.annotation.*;



@RestController
public class SuggerimentiController {

    @Autowired
    private PostService postService;
    @Autowired
    private UtenteService utenteService;


    @GetMapping("/cerca")
    public List<String> testRicerca(@RequestParam("q") String q,
                                    @RequestParam(value = "tipo", defaultValue = "post") String tipo) {
        if ("utenti".equalsIgnoreCase(tipo)) {
            return utenteService.findNomiByKeyword(q); // metodo da implementare
        } else {
            return postService.findTitoliByKeyword(q);
        }
    }

}

