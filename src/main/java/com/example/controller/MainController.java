package com.example.controller;

import com.example.model.Post;
import com.example.model.PostDTO;
import com.example.service.PostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.web.bind.annotation.RequestMapping;

import java.security.Principal;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class MainController {

    @Autowired
    private PostService postService;

    @RequestMapping({"/", "/homepage"})
    public String homepage(Authentication authentication, Model model, Principal principal) {


            // Utente loggato: vai alla homepage iniziale
            //carico i post
            List<Post> postList = postService.findAll();
            List<PostDTO> postDTOList = postList.stream()
                    .map(PostDTO::new)
                    .collect(Collectors.toList());
        System.out.println("Numero post caricati: " + postDTOList.size());
        postDTOList.forEach(post -> System.out.println("Titolo post: " + post.getTitolo()));
        postDTOList.forEach(postDTO -> System.out.println("Email autore nel DTO: " + postDTO.getEmailAutore()));
        model.addAttribute("listaPost", postDTOList);



        System.out.println("email loggato: " + principal.getName());
        //carico anche l'email dell'utente loggato per le azioni personalizzate;
            model.addAttribute("emailUtenteLoggato", principal.getName());

        // Controlla se l'utente ha il ruolo admin
        boolean isAdmin = false;
        if (authentication != null) {
            isAdmin = authentication.getAuthorities().stream()
                    .map(GrantedAuthority::getAuthority)
                    .anyMatch(role -> role.equals("ROLE_ADMIN"));
        }

        model.addAttribute("isAdmin", isAdmin);

            return "homepage";

    }
}

