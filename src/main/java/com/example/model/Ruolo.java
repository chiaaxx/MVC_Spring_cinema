package com.example.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.Size;


import java.util.List;

//@Getter
//@Setter
@Entity
//@Indexed //serve per hibernate search
@Table(name="RUOLO")
public class Ruolo {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Size(min=2, max=50)
    @Column(name = "NOME", nullable = false)
    private String nome;

    // lista degli utenti per ruolo
    @OneToMany(mappedBy = "ruolo", fetch = FetchType.LAZY)
    private List<Utente> utenti;

    // Relazione molti a molti con Post (tabella POST_RUOLO)
    @ManyToMany(mappedBy = "ruoli")
    private List<Post> posts;


    public Ruolo() {}



    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public List<Utente> getUtenti() {
        return utenti;
    }

    public void setUtenti(List<Utente> utenti) {
        this.utenti = utenti;
    }

    public List<Post> getPosts() {
        return posts;
    }

    public void setPosts(List<Post> posts) {
        this.posts = posts;
    }

}
