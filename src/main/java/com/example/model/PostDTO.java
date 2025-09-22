package com.example.model;

import lombok.Getter;
import lombok.Setter;

import java.text.SimpleDateFormat;

@Getter
@Setter

public class PostDTO {
    private Long id;
    private String titolo;
    private String testo;
    private String email;
    private Double pagamento;
    private String datadicreazione;
    private String emailAutore;

    public PostDTO(Post post) {
        this.id = post.getId();
        this.titolo = post.getTitolo();
        this.testo = post.getTesto();
        this.email = post.getEmail();
        this.pagamento = post.getPagamento();
        this.datadicreazione = new SimpleDateFormat("yyyy-MM-dd").format(post.getDatadicreazione());
        this.emailAutore = post.getUtente_id().getEmail();

    }



}
