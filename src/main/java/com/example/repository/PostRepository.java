package com.example.repository;

import com.example.model.Post;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Repository
public interface PostRepository extends JpaRepository<Post, Long>, JpaSpecificationExecutor<Post> {

    // già presente
    List<Post> findByTitoloContainingIgnoreCase(String str);
    @Query("SELECT p FROM Post p JOIN FETCH p.utente_id WHERE p.id = :id")
    Optional<Post> findByIdWithUtente(@Param("id") Long id);

    @Modifying
    @Transactional
    @Query("DELETE FROM Post p WHERE p.utente_id.id = :utenteId")
    void deleteByUtenteId(@Param("utenteId") Long utenteId);


    @Modifying
    @Transactional
    @Query(value = "DELETE FROM post_ruolo WHERE post_id IN (SELECT id FROM post WHERE utente_id = :utenteId)", nativeQuery = true)
    void deletePostRuoloByUtenteId(@Param("utenteId") Long utenteId);

  
}
