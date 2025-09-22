package com.example.controller;

import com.example.model.Ruolo;
import com.example.model.Utente;
import com.example.service.RuoloService;
import com.example.service.UtenteService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@SessionAttributes("utente")
public class UpdateUtenteController {

    @Autowired
    private UtenteService utenteService;
    @Autowired
    private RuoloService ruoloService;


    @RequestMapping(value = "/updateUtente/{id}", method = RequestMethod.GET)
    public String selectForUpdate(@PathVariable Long id, Model model) {
        Utente utente = utenteService.findById(id);
        model.addAttribute("utente", utente);

        List<Ruolo> ruoli = ruoloService.findAll();
        model.addAttribute("listaRuoli", ruoli);
        return "creaUtente";
    }
    @RequestMapping(value = "/updateUtenteFailed", method = RequestMethod.GET)
    public String updateUtenteFailed(Model model, @ModelAttribute("message") String message) {
        model.addAttribute("errorMessage", message);
        return "creaUtente";
    }
    @RequestMapping(value = "/updateUtente", method = RequestMethod.POST)
    public String performUpdateUtente(@ModelAttribute Utente utente, RedirectAttributes redirectAttributes, SessionStatus sessionStatus) {
        String message = null;
        String viewName = null;
        try {
            utenteService.save(utente);
            message = "Utente aggiornato!" + utente.getId();
            viewName = "redirect:/bachecaHome";
            sessionStatus.setComplete();
        } catch (Exception e) {
            message = "Aggiornamento utente fallito: " + e.getMessage();
            e.printStackTrace();
            viewName = "redirect:/updateUtenteFailed";

        }
        redirectAttributes.addFlashAttribute("message", message);
        return viewName;
    }


}
