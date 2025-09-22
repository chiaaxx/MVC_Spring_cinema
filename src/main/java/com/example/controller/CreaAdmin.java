package com.example.controller;


import com.example.model.Admin;
import com.example.model.Ruolo;
import com.example.model.Utente;
import com.example.service.AdminService;
import com.example.service.RuoloService;
import com.example.service.UtenteService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.validation.Valid;

import java.util.Arrays;
import java.util.List;

@Controller
@SessionAttributes("admin")
public class CreaAdmin {

    @Autowired
    private AdminService adminService;



    @RequestMapping(value = "/creaAdmin", method = RequestMethod.GET)
    public String startcreaUtente(Model model) {
        System.out.println("entrata1");
        model.addAttribute("admin", new Admin());

        return "creaAdmin";
    }


    @RequestMapping(value = "/creaAdminFailed", method = RequestMethod.GET)
    public String creaAdminFailed() {
        return "creaAdmin";
    }

    @RequestMapping(value = "/creaAdmin", method = RequestMethod.POST)
    public String performcreaAdmin(@ModelAttribute @Valid Admin admin, BindingResult result, RedirectAttributes redirectAttributes, SessionStatus sessionStatus) {
        String message=null;
        String viewName=null;

        // Controlla se ci sono errori di validazione
        if (result.hasErrors()) {
            redirectAttributes.addFlashAttribute("message", "Dati utente non validi. Riprova.");
            return "redirect:/creaUtenteFailed";  // In caso di errore di validazione, rimanda alla pagina di errore
        }
        try{

            adminService.save(admin);

            // Login dopo la creazione dell'utente
            Authentication auth = new UsernamePasswordAuthenticationToken(
                    admin.getEmail(),
                    admin.getPasswordHash(),
                    Arrays.asList(
                            new SimpleGrantedAuthority("AUTH_ADMIN"),  // Authority per admin
                            new SimpleGrantedAuthority("AUTH_USER")    // Authority per user
                    )

            );

            SecurityContextHolder.getContext().setAuthentication(auth);
            message = "Account creato con successo";
            viewName="redirect:/homepage";
        }catch (Exception e){
            message = "Creazione admin fallita: " + e.getMessage();
            e.printStackTrace();
            viewName = "redirect:/creaAdminFailed";

        }
        redirectAttributes.addFlashAttribute("message", message);
        return viewName;
    }


}
