package com.example.controller;

import com.example.model.Post;
import com.example.model.PostDTO;
import com.example.service.PostService;
import com.example.service.RuoloService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import java.security.Principal;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class MainController {

    @Autowired
    private PostService postService;

    @Autowired
    private RuoloService ruoloService;

    @RequestMapping({"/", "/homepage"})
    public String homepage(Authentication authentication, Model model, Principal principal) {


            // Utente loggato: vai alla homepage iniziale
            //carico i post
            List<Post> postList = postService.findAll();
            List<PostDTO> postDTOList = postList.stream()
                    .map(PostDTO::new)
                    .collect(Collectors.toList());

        model.addAttribute("listaPost", postDTOList);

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

