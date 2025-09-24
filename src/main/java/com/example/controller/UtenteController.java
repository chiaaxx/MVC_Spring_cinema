package com.example.controller;

import com.example.customemailvalidation.ModificaProfilo;
import com.example.customemailvalidation.Registrazione;
import com.example.model.UserRole;
import com.example.model.Utente;
import com.example.model.UtenteDTO;
import com.example.repository.PostRepository;
import com.example.repository.RuoloRepository;
import com.example.repository.UtenteRepository;
import com.example.service.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.Valid;
import jakarta.validation.Validator;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.authentication.WebAuthenticationDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

//controller che gestisce la creazione, la modifica e l'eliminazione di un utente.


@Controller
@SessionAttributes("utente")
public class UtenteController {


    private static final Logger logger = LoggerFactory.getLogger(UtenteController.class);

    private Set<UserRole> userRoles;



    @Autowired
    private UtenteValidationService utenteValidationService;



    @Autowired
    private Validator validator;

    @Autowired
    private RuoloRepository ruoloRepository;

    @Autowired
    private UtenteRepository utenteRepository;

    @Autowired
    private PostRepository postRepository;

    @Autowired
    private UserRoleServiceImpl userRoleService;

    @Autowired
    private PostService postService;

    @Autowired
    private UtenteService utenteService;
    @Autowired
    private RuoloService ruoloService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private AuthenticationManager authenticationManager;


    //REGISTRAZIONE NUOVO UTENTE:

    //visualizzazione del form di registrazione
    @RequestMapping(value = "/registrazione", method = RequestMethod.GET)
    public String showregistrazioneForm(Model model) {
        model.addAttribute("nuovoUtente", new UtenteDTO()); //carico nuovo utente
        model.addAttribute("listaRuoli", ruoloService.findAll()); //carico i ruoli
        return "registrazione";
    }


    //salvataggio nuovo utente
    @RequestMapping(value = "/registrazione", method = RequestMethod.POST)
    public String salvaRegistrazioneUtente(@ModelAttribute("nuovoUtente") @Validated(Registrazione.class) UtenteDTO utenteDTO, BindingResult result, RedirectAttributes redirectAttributes, SessionStatus sessionStatus, HttpServletRequest request) {
        String message=null;
        String viewName=null;

        // CONTROLLA SE CI SONO ERRORI DI VALIDAZIONE
        Map<String, String> errors = utenteValidationService.validate(utenteDTO, result);

        if (!errors.isEmpty()) {
            redirectAttributes.addFlashAttribute("validationErrors", errors);
            redirectAttributes.addFlashAttribute("message", "Dati utente non validi. Riprova.");
            return "redirect:/registrazione";
        }

            utenteService.registerNewUserAccount(utenteDTO);

            //AUTOLOGIN
            // creo un token di autenticazione con email e password in chiaro
            UsernamePasswordAuthenticationToken authToken =
                    new UsernamePasswordAuthenticationToken(utenteDTO.getEmail(), utenteDTO.getPassword());
            // imposta i dettagli della richiesta
            authToken.setDetails(new WebAuthenticationDetails(request));

            //autentica l'utente usando il tuo CustomAuthenticationProvider
            Authentication authentication = authenticationManager.authenticate(authToken);
            //salva l'utente autenticato nel contesto di sicurezza
            SecurityContextHolder.getContext().setAuthentication(authentication);

            // crea la sessione http, se non esiste, e salva il contesto nella sessione
            HttpSession session = request.getSession(true);
            session.setAttribute("SPRING_SECURITY_CONTEXT", SecurityContextHolder.getContext());

            viewName= "redirect:/homepage";


        return viewName;
    }

    //VALIDAZIONE

    @PostMapping("/validate")
    public ResponseEntity<?> validateUtente(@RequestBody UtenteDTO utenteDTO) {

        System.out.println("VALIDATE CHIAMATO: " + utenteDTO);

        // il gruppo di validazione: modifica o registrazione
        Class<?> gruppoValidazione = (utenteDTO.getId() == null) ? Registrazione.class : ModificaProfilo.class;

        Set<ConstraintViolation<UtenteDTO>> violations = validator.validate(utenteDTO, gruppoValidazione);

        Map<String, String> errors = new HashMap<>();

        for (ConstraintViolation<UtenteDTO> violation : violations) {
            String property = violation.getPropertyPath().toString();
            String message = violation.getMessage();
            errors.put(property, message);
        }

        // controllo email
        if (utenteDTO.getId() != null) {
            Utente utenteOriginale = utenteService.findById(utenteDTO.getId());
            if (!utenteDTO.getEmail().equals(utenteOriginale.getEmail()) &&
                    utenteService.existsByEmail(utenteDTO.getEmail())) {
                errors.put("email", "Email già utilizzata");
            }
        } else {
            if (utenteService.existsByEmail(utenteDTO.getEmail())) {
                errors.put("email", "Email già utilizzata");
            }
        }

        if (!errors.isEmpty()) {
            System.out.println("Errori restituiti:");
            errors.forEach((k, v) -> System.out.println(k + " => " + v));
            return ResponseEntity.badRequest().body(errors);
        }

        return ResponseEntity.ok().build();
    }



    //MODIFICA UTENTE:

    //form per modificare il profilo personale dell'utente
    @RequestMapping(value = "/profilo", method = RequestMethod.GET)
    public String showProfiloForm(Model model, Principal principal) {

        String email = principal.getName(); // prendi email dell'utente loggato
        Utente utente = utenteService.findByEmail(email);

        if (utente == null) {
            // Se utente non trovato, redirect a registrazione o pagina di errore
            return "redirect:/registrazione";
        }

        // Creo DTO e mappo i campi da Utente a UtenteDTO
        UtenteDTO dto = new UtenteDTO();
        dto.setId(utente.getId());
        dto.setNome(utente.getNome());
        dto.setCognome(utente.getCognome());
        dto.setEmail(utente.getEmail());
        dto.setIntroduzione(utente.getIntroduzione());
        dto.setWebsite(utente.getWebsite());
        dto.setNomeAzienda(utente.getNomeAzienda());
        dto.setRuolo(utente.getRuolo() != null ? utente.getRuolo().getNome() : null);

        model.addAttribute("modificautente", dto);
        model.addAttribute("listaRuoli", ruoloService.findAll()); // lista dei ruoli per il form

        return "profilo"; // nome della jsp
    }



    //modifica del profilo utente
    @RequestMapping(value = "/profilo", method = RequestMethod.POST)
    public String salvaModificaProfilo(@ModelAttribute("modificautente") @Valid UtenteDTO utenteDTO, BindingResult result,
                                       RedirectAttributes redirectAttributes, SessionStatus sessionStatus,
                                       Principal principal) {

        Map<String, String> errors = utenteValidationService.validate(utenteDTO, result);

        //controllo validazione dati
        if (!errors.isEmpty()) {
            redirectAttributes.addFlashAttribute("validationErrors", errors);
            redirectAttributes.addFlashAttribute("message", "Errore nella modifica del profilo.");
            return "redirect:/profilo";
        }

        // messaggio di avvenuta modifica profilo
        redirectAttributes.addFlashAttribute("message", "Profilo aggiornato con successo!");

        utenteService.aggiornaProfilo(utenteDTO);
        return "redirect:/homepage";

    }


    //ELIMINA UTENTE


    @RequestMapping(value = "/eliminautente", method = RequestMethod.POST)
    public String eliminaUtente(@RequestParam Long id, RedirectAttributes redirectAttributes, Authentication authentication) {
        try {
            utenteService.eliminaUtenteCompleto(id);

            redirectAttributes.addFlashAttribute("message", "Utente eliminato con successo.");

            // Se è admin, torna a ricerca, altrimenti login
            if (authentication.getAuthorities().stream().anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"))) {
                return "redirect:/ricerca";
            } else {
                return "redirect:/login";
            }

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("message", "Errore durante l'eliminazione: " + e.getMessage());
            return "redirect:/profilo";
        }
    }




}
