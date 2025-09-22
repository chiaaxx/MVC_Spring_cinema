package com.example.model;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.util.Set;

@Getter
@Setter
@Entity
@Table(name = "USER_ROLE")
public class UserRole {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // es: "ROLE_USER", "ROLE_ADMIN" ruoli di loggin
    @Column(nullable = false, unique = true)
    private String name;

    @ManyToMany(mappedBy = "userRoles")
    private Set<Utente> utenti;
}

