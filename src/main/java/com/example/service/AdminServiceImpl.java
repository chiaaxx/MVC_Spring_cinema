package com.example.service;

import com.example.model.Admin;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class AdminServiceImpl implements AdminService {

    @PersistenceContext
    private EntityManager em;

    private final PasswordEncoder passwordEncoder;

    public AdminServiceImpl(PasswordEncoder passwordEncoder) {
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public List<Admin> findAll() {
        return em.createQuery("SELECT a FROM Admin a", Admin.class).getResultList();
    }

    @Override
    public Admin findByEmail(String email) {
        TypedQuery<Admin> query = em.createQuery("SELECT a FROM Admin a WHERE a.email = :email", Admin.class);
        query.setParameter("email", email);
        List<Admin> results = query.getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public Admin findByEmailPassword(String email, String password) {
        Admin admin = findByEmail(email);
        if (admin != null && passwordEncoder.matches(password, admin.getPasswordHash())) {
            return admin;
        }
        return null;
    }



    public Admin save(Admin admin) {
        // Recupera admin esistente (se presente)
        Admin existing = findByEmail(admin.getEmail());

        // Se è nuovo o password modificata, codifica
        if (admin.getPasswordHash() != null && !admin.getPasswordHash().isEmpty()) {
            boolean shouldEncode = existing == null || !admin.getPasswordHash().equals(existing.getPasswordHash());
            if (shouldEncode) {
                admin.setPasswordHash(passwordEncoder.encode(admin.getPasswordHash()));
            }
        }

        if (existing == null) {
            em.persist(admin); // nuovo admin
            return admin;
        } else {
            return em.merge(admin); // update
        }
    }
}
