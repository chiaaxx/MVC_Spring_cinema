package com.example.specification;


import com.example.model.Post;
import org.springframework.data.jpa.domain.Specification;

public class PostSpecifications {

    public static Specification<Post> titoloContiene(String keyword) {
        return (root, query, cb) ->
                cb.like(cb.lower(root.get("titolo")), "%" + keyword.toLowerCase() + "%");
    }

    public static Specification<Post> testoContiene(String keyword) {
        return (root, query, cb) ->
                cb.like(cb.lower(root.get("testo")), "%" + keyword.toLowerCase() + "%");
    }

    public static Specification<Post> titoloOTestoContiene(String keyword) {
        return (root, query, cb) -> {
            String pattern = "%" + keyword.toLowerCase() + "%";
            return cb.or(
                    cb.like(cb.lower(root.get("titolo")), pattern),
                    cb.like(cb.lower(root.get("testo")), pattern)
            );
        };
    }


    public static Specification<Post> pagamentoMinimo(Double min) {
        return (root, query, cb) ->
                cb.greaterThanOrEqualTo(root.get("pagamento"), min);
    }

    public static Specification<Post> pagamentoMassimo(Double max) {
        return (root, query, cb) ->
                cb.lessThanOrEqualTo(root.get("pagamento"), max);
    }
}
