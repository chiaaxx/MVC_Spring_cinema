package com.example.model;

import lombok.Getter;
import lombok.Setter;

import jakarta.persistence.*;
import jakarta.validation.constraints.Size;



import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;



@Getter
@Setter
@Entity
@Table(name="ADMIN")
public class Admin {

    @Id
    @Size(min=2, max=50)
    @Column(name = "EMAIL", nullable = false, unique=true)
    private String email;
    @Column(name = "PASSWORD_H", nullable = false)
    private String passwordHash;

    public Admin() {

    }

    public Admin(String email, String passwordHash) {
        this.email = email;
        this.passwordHash = passwordHash;
    }


}
