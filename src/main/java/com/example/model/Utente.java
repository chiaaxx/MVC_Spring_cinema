package com.example.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

import java.util.Set;


/*Now we create our domain entity class (POJO).
We will create an Utente entity object and we will use Hibernate annotation and JPA (Java persistence API)
annotations to map it to Utente database table.
(in altre parole Hibernate crea le tabelle del db direttamente leggendo le seguenti classi POJO.)
Along with creating entity class, make sure to create a database SpringMVC and a table employee.*/

@Getter
@Setter
@Entity

@Table(name="UTENTE", schema = "cine")
public class Utente {


    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "{NotBlank.utente.nome}")
    @Size(min=2, max=50,message = "{Size.utente.nome}")
    @Column(name = "NOME", nullable = false)
    private String nome;

    @NotBlank(message = "{NotBlank.utente.cognome}")
    @Size(min=2, max=50,message = "{Size.utente.cognome}")
    @Column(name = "COGNOME", nullable = false)
    private String cognome;

    // Campo transitorio per la password in chiaro, usato per validazione e inserimento
    @Transient
    private String password;

    @Column(name = "PASSWORD_H", nullable = false)
    private String passwordHash;

    @Size(max=200, message = "{Size.utente.introduzione}")
    @Column(name = "INTRODUZIONE", nullable = true)
    private String introduzione;

    @NotBlank(message = "{NotBlank.utente.email}")
    @Email(message = "{Email.utente.email}")
    @Size(max = 50, message = "{Size.utente.email}")
    @Column(name = "EMAIL", nullable = false, unique = true)
    private String email;

    @Size(max=50, message = "{Size.utente.website}")
    @Column(name = "WEBSITE")
    private String website;


    @ManyToOne(fetch = FetchType.EAGER)  // Caricamento esplicito della relazione, serve per findUtenti;
    @JoinColumn(name = "RUOLO", nullable = false)
    @NotNull(message = "{NotNull.utente.ruolo}")
    private Ruolo ruolo;

    @Column(name = "NOMEAZIENDA")
    private String nomeAzienda;

    @ManyToMany(fetch = FetchType.EAGER)
    @JoinTable(
            name = "UTENTE_USER_ROLES",
            joinColumns = @JoinColumn(name = "utente_id"),
            inverseJoinColumns = @JoinColumn(name = "user_role_id")
    )
    private Set<UserRole> userRoles;

    /*con @Transient creo delle variabili temporanee che non si salvano nel db.*/
    @Transient
    private Long ruoloId;

    @Transient
    private String ruoloNome;

    public String getRuoloNome() {return ruolo != null ? ruolo.getNome() : ruoloNome;}

    public void setRuoloNome(String ruoloNome) {this.ruoloNome = ruoloNome;}

    public Long getRuoloId() {
        return ruoloId;
    }

    public void setRuoloId(Long ruoloId) {
        this.ruoloId = ruoloId;
    }

    public Utente(String nome,String cognome,String passwordHash,String email, String introduzione,Ruolo ruolo, String website){
        setPasswordHash(passwordHash);
        this.nome=nome;
        this.cognome=cognome;
        this.email=email;
        this.introduzione=introduzione;
        this.ruolo=ruolo;
        this.website=website;

    }

    public Utente(String email,String passwordHash){
        this.email=email;
        setPasswordHash(passwordHash);

    }

    public Utente(){ }

    @Override
    public boolean equals(Object obj) {
        if (this == obj)
            return true;
        if (obj == null)
            return false;
        if (!(obj instanceof Utente))
            return false;
        Utente other = (Utente) obj;
        if (id != other.id)
            return false;
        if (email == null) {
            if (other.email != null)
                return false;
        } else if (!email.equals(other.email))
            return false;
        return true;
    }



}
