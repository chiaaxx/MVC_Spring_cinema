package com.example.service;

import com.example.model.Utente;
import com.example.model.UtenteDTO;
import org.springframework.stereotype.Service;

import java.util.List;
//L'interfaccia UtenteService definisce i metodi dei servizi base usati dal controller.

@Service
public interface UtenteService {

    List<Utente> findAll();
    Utente findById(Long id);
    Utente findByEmail(String email);
    Utente findByEmailPasswordUtente(String email, String password);
    Utente save(Utente utente);
    List<Utente> findAllWithRoles();
    void delete(Long id);
    boolean isEmailUnique(Long id, String email);
    List<Utente> findAll(int page, int pageSize);
    List<Utente> findAllWithRoles(int page, int pageSize);
    List<String> findNomiByKeyword(String keyword);
    List<Utente> findUtentiFiltrati(String q, String ruolo, String azienda);
    List<String> getAziendeUtenti();
    Utente registerNewUserAccount(UtenteDTO utenteDTO);
    boolean existsByEmail(String email);
    Utente aggiornaProfilo(UtenteDTO utenteDTO);
    void eliminaUtenteCompleto(Long utenteId);


}
