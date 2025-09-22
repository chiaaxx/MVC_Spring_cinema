package com.example.controller;

import com.example.model.Post;
import com.example.model.PostDTO;
import com.example.service.PostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
public class FiltroRicercaPostsController {

    @Autowired
    private PostService postService;

    @GetMapping("/ricerca-filtrata")
    public ResponseEntity<List<PostDTO>> ricercaFiltrata(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) Double pagamentoMin,
            @RequestParam(required = false) Double pagamentoMax,
            @RequestParam(required = false) String ordineData,
            @RequestParam(required = false) String ordinePagamento) {

        List<Post> posts = postService.findWithFilters(q, pagamentoMin, pagamentoMax, ordineData, ordinePagamento);

        List<PostDTO> postDTOs = posts.stream()
                .map(PostDTO::new)
                .toList();



        return ResponseEntity.ok(postDTOs);
    }


}
