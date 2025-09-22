package com.example.service;

import com.example.model.Ruolo;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public interface RuoloService{

    List<Ruolo> findAll();
    Ruolo findById(Long id);
    List<Ruolo> findByIds(List<Long> ids);
    Optional<Ruolo> findByNome(String nome);
}
