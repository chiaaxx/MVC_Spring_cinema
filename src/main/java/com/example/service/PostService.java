package com.example.service;

import com.example.model.Post;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public interface PostService {

    List<Post> findAll();
    Post save(Post post);
    void delete(Long id);
    Post findById(Long id);
    List<Post> findAll(int page, int pageSize);
    List<Post> findWithFilters(String query, Double min, Double max, String ordineData, String ordinePagamento);
    List<String> findTitoliByKeyword(String keyword);
    Post findByIdWithUtente(Long id);

}
