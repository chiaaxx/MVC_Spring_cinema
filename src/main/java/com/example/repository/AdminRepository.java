package com.example.repository;

import com.example.model.Admin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface AdminRepository extends JpaRepository<Admin, Long>, JpaSpecificationExecutor<Admin> {

    // Cerca admin per email
    Optional<Admin> findByEmail(String email);


    // Cerca admin per email e passwordHash
    Admin findByEmailAndPasswordHash(String email, String passwordHash);
}
