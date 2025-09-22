package com.example.service;

import com.example.model.Post;

import com.example.repository.PostRepository;
import com.example.specification.PostSpecifications;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Repository;

import org.springframework.transaction.annotation.Transactional;

import java.util.List;



@Repository
@Transactional(readOnly = true)
public class PostServiceImpl implements PostService {

    @Autowired
    private PostRepository postRepository;

    @PersistenceContext
    private EntityManager em;

    @Override
    public Post findById(Long id) {
        return em.find(Post.class, id);
    }

    @Override
    public List<Post> findAll() {
        return em.createQuery("SELECT p FROM Post p", Post.class).getResultList();
    }



    @Override
    @Transactional
    public Post save(Post post) {
        if (post.getId() == null) {
            em.persist(post); // nuovo post
            return post;
        } else {
            return em.merge(post); // aggiornamento
        }
    }


    @Override
    @Transactional
    public void delete(Long id) {
        Post post = em.find(Post.class, id);
        if (post != null) {
            em.remove(post);
        }
    }

    public List<Post> findWithFilters(String query, Double min, Double max, String ordineData, String ordinePagamento) {

        Specification<Post> spec = Specification.where(null);

        if (query != null && !query.trim().isEmpty()) {
            spec = spec.and(PostSpecifications.titoloContiene(query)
                    .or(PostSpecifications.testoContiene(query))); // se vuoi cercare anche nel testo
        }

        if (min != null) {
            spec = spec.and(PostSpecifications.pagamentoMinimo(min));
        }

        if (max != null) {
            spec = spec.and(PostSpecifications.pagamentoMassimo(max));
        }

        // Qui costruisci la Sort in base ai parametri ordineData e ordinePagamento
        Sort sort = Sort.unsorted();
        if ("asc".equalsIgnoreCase(ordineData)) {
            sort = sort.and(Sort.by("datadicreazione").ascending());
        } else if ("desc".equalsIgnoreCase(ordineData)) {
            sort = sort.and(Sort.by("datadicreazione").descending());
        }

        if ("asc".equalsIgnoreCase(ordinePagamento)) {
            sort = sort.and(Sort.by("pagamento").ascending());
        } else if ("desc".equalsIgnoreCase(ordinePagamento)) {
            sort = sort.and(Sort.by("pagamento").descending());
        }

        return postRepository.findAll(spec, sort);
    }

    @Override
    public List<Post> findAll(int page, int pageSize) {
        TypedQuery<Post> query = em.createQuery("SELECT p FROM Post p", Post.class);
        query.setFirstResult(page * pageSize);
        query.setMaxResults(pageSize);
        return query.getResultList();
    }

    @Override
    public List<String> findTitoliByKeyword(String keyword) {
        String jpql = "SELECT DISTINCT p.titolo FROM Post p WHERE LOWER(p.titolo) LIKE :keyword";
        TypedQuery<String> query = em.createQuery(jpql, String.class);
        query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
        query.setMaxResults(10);  // per esempio limitiamo a 10 suggerimenti
        return query.getResultList();
    }


    public Post findByIdWithUtente(Long id) {
        return postRepository.findByIdWithUtente(id).orElse(null);
    }

}
