package com.example.controller;

import com.example.service.RuoloService;
import com.example.service.UtenteService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import java.util.List;
import java.util.stream.Collectors;

// @Controller: bean singleton all'interno del contenitore di Spring.
// @RequestMapping applicata ai metodi mappa i metodi alle URI delle richieste,
// che saranno gestite da quei controller (bean).
// L'annotazione @Autowired serve per iniettare automaticamente un bean di tipo PersonService,
// disponibile nel contenitore Spring.

@Controller
@ComponentScan("com.example")
public class RicercaUtentiController {

    @Autowired
    private UtenteService utenteService;
    @Autowired
    private RuoloService ruoloService;

    @RequestMapping(value = "/ricerca", method = RequestMethod.GET)
    public String findAllPersons(Authentication authentication,Model model) {


        boolean isAdmin = false;
        if(authentication != null) {
            isAdmin = authentication.getAuthorities().stream()
                    .map(GrantedAuthority::getAuthority)
                    .anyMatch(role -> role.equals("ROLE_ADMIN"));
        }


        List<String> aziendePulite = utenteService.getAziendeUtenti().stream()
                .filter(a -> a != null && !a.trim().isEmpty())
                .collect(Collectors.toList());
        model.addAttribute("listaAziende", aziendePulite);
        model.addAttribute("isAdmin", isAdmin);
        model.addAttribute("utenti", utenteService.findAllWithRoles());
        model.addAttribute("listaRuoli", ruoloService.findAll());
        return "ricerca";
    }
}