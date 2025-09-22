package com.example.repository;


import com.example.model.Utente;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;


@Repository
public interface UtenteRepository extends JpaRepository<Utente, Long>, JpaSpecificationExecutor<Utente> {

    // Cerca utente per email
    Utente findByEmail(String email);

    // Cerca utente per email e passwordHash
    Utente findByEmailAndPasswordHash(String email, String passwordHash);

    boolean existsByEmail(String email);

}
