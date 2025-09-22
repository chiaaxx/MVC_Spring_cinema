package com.example.service;

import com.example.model.UtenteDTO;
import com.example.repository.RuoloRepository;
import com.example.repository.UtenteRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.validation.BindingResult;
import java.util.HashMap;
import java.util.Map;

@Service
public class UtenteValidationServiceImpl implements UtenteValidationService {

    @Autowired
    private UtenteRepository utenteRepository;

    @Autowired
    private RuoloRepository ruoloRepository;
    public Map<String, String> validate(UtenteDTO utenteDTO, BindingResult bindingResult) {
        Map<String, String> errors = new HashMap<>();

        // Validazione base da annotazioni
        if (bindingResult.hasErrors()) {
            bindingResult.getFieldErrors().forEach(err -> errors.put(err.getField(), err.getDefaultMessage()));
        }

        // Controllo password solo se è una registrazione (utente nuovo)
        if (utenteDTO.getId() == null || utenteDTO.getId() == 0) {
            if (utenteDTO.getPassword() == null || utenteDTO.getPassword().isBlank()) {
                errors.put("password", "La password è obbligatoria");
            } else if (utenteDTO.getPassword().length() < 4) {
                errors.put("password", "La password deve essere almeno di 4 caratteri");
            }
        }

        // Ruolo obbligatorio e valido
        if (utenteDTO.getRuolo() == null || utenteDTO.getRuolo().isBlank()) {
            errors.put("ruolo", "Ruolo obbligatorio");
        } else if (ruoloRepository.findByNome(utenteDTO.getRuolo()).isEmpty()) {
            errors.put("ruolo", "Ruolo non valido");
        }

        // Email già presente, solo se è cambiata (in modifica)
        if (utenteDTO.getId() != null) {
            // caso modifica profilo
            var utenteEsistente = utenteRepository.findById(utenteDTO.getId());
            if (utenteEsistente.isPresent()) {
                var originale = utenteEsistente.get();
                if (!utenteDTO.getEmail().equalsIgnoreCase(originale.getEmail()) &&
                        utenteRepository.findByEmail(utenteDTO.getEmail()) != null) {
                    errors.put("email", "Esiste già un account con questa email");
                }
            }
        } else {
            // caso registrazione
            if (utenteRepository.findByEmail(utenteDTO.getEmail()) != null) {
                errors.put("email", "Esiste già un account con questa email");
            }
        }

        return errors;
    }

}

