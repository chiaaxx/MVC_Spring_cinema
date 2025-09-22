package com.example.controller;

import com.example.model.Utente;
import com.example.model.UtenteDTO;
import com.example.service.UtenteService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
public class FiltroRicercaUtentiController {

    @Autowired
    private UtenteService utenteService;

    @GetMapping("/ricerca-utenti")
    public ResponseEntity<List<UtenteDTO>> ricercaUtenti(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String ruolo,
            @RequestParam(required = false) String azienda) {

        List<Utente> utenti = utenteService.findUtentiFiltrati(q, ruolo, azienda);

        List<UtenteDTO> utentiDTO = utenti.stream()
                .map(UtenteDTO::new)
                .toList();


        return ResponseEntity.ok(utentiDTO);
    }
}
