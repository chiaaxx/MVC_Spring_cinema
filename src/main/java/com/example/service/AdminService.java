package com.example.service;

import com.example.model.Admin;
import com.example.model.Utente;
import org.springframework.stereotype.Service;


import java.util.List;

@Service
public interface AdminService {

    List<Admin> findAll();
    Admin findByEmail(String email);
    Admin findByEmailPassword(String email, String password);
    Admin save(Admin person);
}
