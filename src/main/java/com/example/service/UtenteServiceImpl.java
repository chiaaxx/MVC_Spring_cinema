package com.example.service;

import com.example.model.Ruolo;
import com.example.model.UserRole;
import com.example.model.Utente;
import com.example.model.UtenteDTO;
import com.example.repository.PostRepository;
import com.example.repository.UtenteRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;


//UtenteServiceImpl è un'implementazione del servizio UtenteService che gestisce le transazioni
// e utilizza il bean UtenteDao per eseguire operazioni di persistenza.
// Il suo ruolo, in questo contesto, è semplicemente quello di delegare le operazioni al proprio DAO,
// oltre a garantire la gestione delle transazioni.

@Service
@Transactional
public class  UtenteServiceImpl implements UtenteService {

    @PersistenceContext
    private EntityManager entityManager;




    @Autowired
    private PostRepository postRepository;


    @Autowired
    private UserRoleService userRoleService;

    @Autowired
    private RuoloService ruoloService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private UtenteRepository utenteRepository;

    // Metodo per recuperare tutti gli utenti con il loro ruolo
    public List<Utente> findAllWithRoles() {
        String jpql = "SELECT u FROM Utente u JOIN FETCH u.ruolo";
        return entityManager.createQuery(jpql, Utente.class).getResultList();
    }

    // Il metodo findAll() standard recupera solo gli utenti senza caricare i loro ruolo.
    @Override
    public List<Utente> findAll() {
        return entityManager.createQuery("SELECT u FROM Utente u", Utente.class).getResultList();
    }

    @Override
    public Utente findById(Long id) {
        String jpql = "SELECT u FROM Utente u JOIN FETCH u.ruolo WHERE u.id = :id";
        return entityManager.createQuery(jpql, Utente.class)
                .setParameter("id", id)
                .getSingleResult();
    }

    @Override
    public Utente findByEmail(String email) {
        List<Utente> result = entityManager.createQuery(
                        "SELECT u FROM Utente u WHERE u.email = :email", Utente.class)
                .setParameter("email", email)
                .getResultList();
        return result.isEmpty() ? null : result.get(0);
    }


    @Override
    public boolean isEmailUnique(Long id, String email) {
        Utente utente = findByEmail(email);
        return (utente == null || ((id != null) && (utente.getId().equals(id))));
    }

    @Override
    @Transactional
    public Utente save(Utente utente) {
        // Se la password è stata modificata o è nuova, la codifichiamo
        if (utente.getPasswordHash() != null && !utente.getPasswordHash().isEmpty()) {
            Utente existing = null;
            if (utente.getId() != null) {
                existing = entityManager.find(Utente.class, utente.getId());
            }

            // Se è nuovo o la password è cambiata
            boolean shouldEncode = existing == null || !utente.getPasswordHash().equals(existing.getPasswordHash());

            if (shouldEncode) {
                utente.setPasswordHash(passwordEncoder.encode(utente.getPasswordHash()));
            }
        }

        // Persist o Merge
        if (utente.getId() == null) {
            entityManager.persist(utente);
            return utente;
        } else {
            return entityManager.merge(utente);
        }
    }


    @Override
    public Utente findByEmailPasswordUtente(String email, String password) {
        Utente utente = findByEmail(email);
        if (utente != null && passwordEncoder.matches(password, utente.getPasswordHash())) {
            return utente;
        }
        return null;
    }

    @Override
    public void delete(Long id) {
        Utente utente = entityManager.find(Utente.class, id);
        if (utente != null) {
            entityManager.remove(utente);
        }
    }

    @Override
    public List<Utente> findAll(int page, int pageSize) {
        String jpql = "SELECT u FROM Utente u";
        return entityManager.createQuery(jpql, Utente.class)
                .setFirstResult(page * pageSize)
                .setMaxResults(pageSize)
                .getResultList();
    }
    @Override
    public List<Utente> findAllWithRoles(int page, int pageSize) {
        String jpql = "SELECT u FROM Utente u JOIN FETCH u.ruolo";
        return entityManager.createQuery(jpql, Utente.class)
                .setFirstResult(page * pageSize)
                .setMaxResults(pageSize)
                .getResultList();
    }

    @Override
    public List<String> findNomiByKeyword(String keyword) {
        String jpql = """
        SELECT CONCAT(u.nome, ' ', u.cognome)
        FROM Utente u
        WHERE LOWER(u.nome) LIKE LOWER(CONCAT('%', :keyword, '%'))
           OR LOWER(u.cognome) LIKE LOWER(CONCAT('%', :keyword, '%'))
    """;

        TypedQuery<String> query = entityManager.createQuery(jpql, String.class);
        query.setParameter("keyword", keyword);
        return query.getResultList();
    }

    @Override
    public List<Utente> findUtentiFiltrati(String q, String ruolo, String azienda) {
        StringBuilder jpql = new StringBuilder("SELECT u FROM Utente u JOIN FETCH u.ruolo WHERE 1=1");

        if (q != null && !q.isBlank()) {
            jpql.append(" AND (LOWER(u.nome) LIKE LOWER(CONCAT('%', :q, '%')) OR LOWER(u.cognome) LIKE LOWER(CONCAT('%', :q, '%')))");
        }
        if (ruolo != null && !ruolo.isBlank()) {
            jpql.append(" AND u.ruolo.nome = :ruolo");
        }
        if (azienda != null && !azienda.isBlank()) {
            jpql.append(" AND u.nomeAzienda = :azienda");
        }

        TypedQuery<Utente> query = entityManager.createQuery(jpql.toString(), Utente.class);

        if (q != null && !q.isBlank()) {
            query.setParameter("q", q);
        }
        if (ruolo != null && !ruolo.isBlank()) {
            query.setParameter("ruolo", ruolo);
        }
        if (azienda != null && !azienda.isBlank()) {
            query.setParameter("azienda", azienda);
        }

        return query.getResultList();
    }

    @Override
    public List<String> getAziendeUtenti() {
            String jpql = "SELECT DISTINCT u.nomeAzienda FROM Utente u WHERE u.nomeAzienda IS NOT NULL";
            return entityManager.createQuery(jpql, String.class).getResultList();


    }

    public Utente registerNewUserAccount(UtenteDTO utenteDTO) {


        // prendo ruolo
        Ruolo ruolo = ruoloService.findByNome(utenteDTO.getRuolo())
                .orElseThrow(() -> new RuntimeException("Ruolo non trovato: " + utenteDTO.getRuolo()));

        // ruolo di sicurezza
        UserRole userRole = userRoleService.findByName("ROLE_USER")
                .orElseThrow(() -> new RuntimeException("Ruolo di sicurezza non trovato"));

        // conversione da UtenteDTO a Utente
        Utente utente = new Utente();
        utente.setNome(utenteDTO.getNome());
        utente.setCognome(utenteDTO.getCognome());
        utente.setEmail(utenteDTO.getEmail());
        utente.setPasswordHash(utenteDTO.getPassword());
        utente.setWebsite(utenteDTO.getWebsite());
        utente.setIntroduzione(utenteDTO.getIntroduzione());
        utente.setNomeAzienda(utenteDTO.getNomeAzienda());
        utente.setRuolo(ruolo);
        utente.setUserRoles(Set.of(userRole));

        return this.save(utente);
    }

    public boolean existsByEmail(String email) {
        return utenteRepository.existsByEmail(email);
    }

    @Override
    @Transactional
    public Utente aggiornaProfilo(UtenteDTO utenteDTO) {

        // trovo l'utente da modificare
        Utente utente = utenteRepository.findById(utenteDTO.getId())
                .orElseThrow(() -> new RuntimeException("Utente non trovato con ID: " + utenteDTO.getId()));

        // aggiorno i campi
        utente.setNome(utenteDTO.getNome());
        utente.setCognome(utenteDTO.getCognome());
        utente.setEmail(utenteDTO.getEmail());
        utente.setWebsite(utenteDTO.getWebsite());
        utente.setIntroduzione(utenteDTO.getIntroduzione());
        utente.setNomeAzienda(utenteDTO.getNomeAzienda());

        // aggiorna il ruolo
        Ruolo ruolo = ruoloService.findByNome(utenteDTO.getRuolo())
                .orElseThrow(() -> new RuntimeException("Ruolo non trovato: " + utenteDTO.getRuolo()));
        utente.setRuolo(ruolo);

        // se l'utente ha inserito una nuova password, la aggiorno
        if (utenteDTO.getPassword() != null && !utenteDTO.getPassword().isBlank()) {
            utente.setPasswordHash(utenteDTO.getPassword());
        }

        return save(utente);
    }


    @Transactional
    public void eliminaUtenteCompleto(Long utenteId) {
        postRepository.deletePostRuoloByUtenteId(utenteId);
        postRepository.deleteByUtenteId(utenteId);
        utenteRepository.deleteById(utenteId);
    }


}
