package com.example.model;

import com.example.customemailvalidation.Registrazione;
import com.example.customemailvalidation.ValidEmail;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UtenteDTO {

    private Long id;

    @NotBlank(message = "{NotBlank.utente.nome}")
    @Size(min = 2, max = 50, message = "{Size.utente.nome}")
    private String nome;

    @NotBlank(message = "{NotBlank.utente.cognome}")
    @Size(min = 2, max = 50, message = "{Size.utente.cognome}")
    private String cognome;


    @NotBlank(message = "{NotBlank.utente.password}", groups = Registrazione.class)
    @Size(min = 4, message = "{Size.utente.password}", groups = Registrazione.class)
    private String password;

    @NotBlank(message = "{NotBlank.utente.email}")
    @ValidEmail(message = "{ValidEmail.utente.email}")
    @Size(max = 50, message = "{Size.utente.email}")
    private String email;

    @Size(max = 200, message = "{Size.utente.introduzione}")
    private String introduzione;

    @Size(max = 50, message = "{Size.utente.website}")
    private String website;

    private String nomeAzienda;

    @NotBlank(message = "{NotBlank.utente.ruolo}")
    private String ruolo;

    public UtenteDTO() {}

    public UtenteDTO(Utente u) {
        this.id = u.getId();
        this.nome = u.getNome();
        this.cognome = u.getCognome();
        this.email = u.getEmail();
        this.introduzione = u.getIntroduzione();
        this.website = u.getWebsite();
        this.nomeAzienda = u.getNomeAzienda();
        this.ruolo = u.getRuolo() != null ? u.getRuolo().getNome() : null;

    }
}
