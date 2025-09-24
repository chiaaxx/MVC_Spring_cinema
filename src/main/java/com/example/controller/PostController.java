package com.example.controller;

//controller che gestisce la creazione la modifica e l'eliminazione di un post.

import com.example.model.Post;
import com.example.model.Ruolo;
import com.example.model.Utente;
import com.example.service.PostService;
import com.example.service.RuoloService;
import com.example.service.UtenteService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.util.*;

@Controller
@SessionAttributes("post")
public class PostController {


    @Autowired
    private PostService postService;
    @Autowired
    private UtenteService utenteService;
    @Autowired
    private RuoloService ruoloService;


    //CREAZIONE POST:
    //visualizzazione del form di aggiunta nuovo post
    @RequestMapping(value = "/post", method = RequestMethod.GET)
    public String showForm(Model model, Principal principal) {

        //verifica se l'utente è loggato
        if (principal == null) {
            return "redirect:/login";
        }

        model.addAttribute("nuovoPost", new Post()); //carico nuovo post
        model.addAttribute("listaRuoli", ruoloService.findAll()); //carico i ruoli
        return "creaPost";
    }

    //salvataggio nuovo post
    @RequestMapping(value = "/salvapost", method = RequestMethod.POST)
    public String salvaPost(@Valid @ModelAttribute("nuovoPost") Post post,
                            BindingResult result,@RequestParam(value = "ruoli", required = false) List<Long> ruoliIds,
                            Model model,
                            Principal principal, RedirectAttributes redirectAttributes) {

        // Se ci sono errori di validazione, torna al form con gli errori
        if (result.hasErrors()) {
            model.addAttribute("listaRuoli", ruoloService.findAll());
            redirectAttributes.addFlashAttribute("errorMessage", "Errore nella creazione del post. Controlla i dati inseriti.");
            return "creaPost";
        }


        // Recupera oggetti Ruolo dal DB
        List<Ruolo> ruoli = ruoliIds != null ? ruoloService.findByIds(ruoliIds) : new ArrayList<>();
        post.setRuoli(ruoli);

        // Aggiungi data di creazione attuale
        post.setDatadicreazione(new Date());

        // Collega il post all'utente loggato
        String email = principal.getName();
        Utente utente = utenteService.findByEmail(email);

        post.setUtente_id(utente);

        // Salva il post
        postService.save(post);

        redirectAttributes.addFlashAttribute("message", "Post creato con successo!");


        return "redirect:/homepage";
    }

    //VALIDAZIONE DEI DATI
    @RequestMapping(value="/post/validate", method=RequestMethod.POST)
    public ResponseEntity<Map<String, String>> validatePostAjax(@Valid @RequestBody Post post, BindingResult bindingResult) {
        Map<String, String> errors = new HashMap<>();

        if (bindingResult.hasErrors()) {
            for (FieldError error : bindingResult.getFieldErrors()) {
                errors.put(error.getField(), error.getDefaultMessage());
            }
            return ResponseEntity.badRequest()
                    .header("Content-Type", "application/json;charset=UTF-8")
                    .body(errors);

        }

        return ResponseEntity.ok().body(errors);
    }

    //MODIFICA POST:
    //visualizzazione del form di modifica post
    @RequestMapping(value = "/modificapost", method = RequestMethod.GET)
    public String showFormModifica(Authentication authentication,@RequestParam("id") Long id, Model model, Principal principal) {

        //recupero post da modificare
        Post post = postService.findById(id);
        if (post == null) {
            return "redirect:/error";
        }

        // verifica che il post appartenga all'utente loggato
        // recupero l'email dell'utente loggato
        String emailUtenteLoggato = principal.getName();

        boolean isAdmin = false;
        if (authentication != null) {
            isAdmin = authentication.getAuthorities().stream()
                    .map(GrantedAuthority::getAuthority)
                    .anyMatch(role -> role.equals("ROLE_ADMIN"));
        }

        // Controlla se il post appartiene all'utente o se è admin
        if (!post.getUtente_id().getEmail().equals(emailUtenteLoggato) && !isAdmin) {
            return "redirect:/error403";
        }

        model.addAttribute("postModifica", post);
        model.addAttribute("listaRuoli", ruoloService.findAll());
        return "modificaPost";
    }

    //salvataggio delle modifiche del post
    @RequestMapping(value = "/modificapost", method = RequestMethod.POST)
    public String salvaModificaPost(@Valid @ModelAttribute("postModifica") Post post,
                                    BindingResult result,Authentication authentication,
                                    @RequestParam(value = "ruoli", required = false) List<Long> ruoliIds,
                                    Model model,
                                    Principal principal,RedirectAttributes redirectAttributes) {

        if (result.hasErrors()) {
            model.addAttribute("listaRuoli", ruoloService.findAll());
            redirectAttributes.addFlashAttribute("errorMessage", "Errore nella modifica del post. Controlla i dati inseriti.");
            return "modificaPost";
        }
        String emailUtenteLoggato = principal.getName();
       // verifica che il post appartenga all'utente loggato
        Post postOriginale = postService.findByIdWithUtente(post.getId());

        if (postOriginale == null ||
                (!postOriginale.getUtente_id().getEmail().equals(emailUtenteLoggato))) {
            redirectAttributes.addFlashAttribute("errorMessage", "Non sei autorizzato a modificare questo post.");
            return "redirect:/error403";
        }

        // modifica campi
        postOriginale.setTitolo(post.getTitolo());
        postOriginale.setTesto(post.getTesto());
        postOriginale.setEmail(post.getEmail());
        postOriginale.setPagamento(post.getPagamento());
        List<Ruolo> ruoli = ruoliIds != null ? ruoloService.findByIds(ruoliIds) : new ArrayList<>();
        postOriginale.setRuoli(ruoli);
        Utente utente = utenteService.findByEmail(emailUtenteLoggato);
        postOriginale.setUtente_id(utente);

        postService.save(postOriginale);
        redirectAttributes.addFlashAttribute("message", "Post modificato con successo!");
        return "redirect:/homepage";
    }

    //ELIMINA POST:
    @PostMapping("/eliminapost")
    public String eliminaPost(@RequestParam("id") Long id, Principal principal, RedirectAttributes redirectAttributes) {

        Post postOriginale = postService.findByIdWithUtente(id);

        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        boolean isAdmin = auth.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"));

        String emailUtenteLoggato = principal.getName();

        // Se il post non esiste o non ha utente associato, accesso negato
        if (postOriginale == null || postOriginale.getUtente_id() == null) {
            redirectAttributes.addFlashAttribute("message", "Post non trovato o accesso negato.");
            return "redirect:/error403";
        }

        // Se NON è admin E NON è proprietario del post: accesso negato
        if (!isAdmin && !postOriginale.getUtente_id().getEmail().equals(emailUtenteLoggato)) {
            redirectAttributes.addFlashAttribute("message", "Non hai i permessi per eliminare questo post.");
            return "redirect:/error403";
        }
        redirectAttributes.addFlashAttribute("message", "Post eliminato con successo.");
        postService.delete(postOriginale.getId());

        return "redirect:/homepage";
    }



}
