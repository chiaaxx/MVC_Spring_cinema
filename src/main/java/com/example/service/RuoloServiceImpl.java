package com.example.service;

import com.example.model.Ruolo;
import com.example.repository.RuoloRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;


@Service
@Transactional
public class RuoloServiceImpl implements RuoloService {

    @PersistenceContext
    private EntityManager em;

    @Autowired
    private RuoloRepository ruoloRepository;

    @Override
    public List<Ruolo> findAll() {
        return em.createQuery("SELECT r FROM Ruolo r", Ruolo.class).getResultList();
    }

    @Override
    public Ruolo findById(Long id) {
        return em.find(Ruolo.class, id);
    }

    @Override
    public List<Ruolo> findByIds(List<Long> ids) {
        return ruoloRepository.findAllById(ids);
    }

    @Override
    public Optional<Ruolo> findByNome(String nome) {return ruoloRepository.findByNome(nome);}

}
