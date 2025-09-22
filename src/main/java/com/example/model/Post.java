package com.example.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;
import org.springframework.format.annotation.DateTimeFormat;
import jakarta.validation.constraints.PositiveOrZero;
import java.util.Date;
import java.util.List;



@Getter
@Setter
@Entity

@Table(name="POST")
public class Post {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "{NotBlank.post.titolo}")
    @Size(min = 2, max = 50, message = "{Size.post.titolo}")
    @Column(name = "TITOLO", nullable = false)
    private String titolo;

    @NotBlank(message = "{NotBlank.post.testo}")
    @Size(min = 2, max = 255, message = "{Size.post.testo}")
    @Column(name = "TESTO", nullable = false)
    private String testo;

    @NotBlank(message = "{NotBlank.post.email}")
    @Email(message = "{Email.post.email}")
    @Size(max = 50, message = "{Size.post.email}")
    @Column(name = "EMAIL", nullable = false)
    private String email;

    @PositiveOrZero(message = "{PositiveOrZero.post.pagamento}")
    @Column(name = "PAGAMENTO", nullable = true)
    private Double pagamento;


    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @Temporal(TemporalType.DATE)
    @Column(name = "DATADICREAZIONE", nullable = false)
    private Date datadicreazione;
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "UTENTE_ID", nullable = false)
    @JsonIgnore // Ignora utente durante serializzazione Post per evitare ricorsione
    private Utente utente_id;
    // Relazione molti a molti con Ruolo tramite tabella POST_RUOLO
    @NotEmpty(message = "{NotEmpty.post.ruoli}")
    @ManyToMany
    @JoinTable(
            name = "POST_RUOLO",
            joinColumns = @JoinColumn(name = "POST_ID"),
            inverseJoinColumns = @JoinColumn(name = "RUOLO_ID")
    )

    private List<Ruolo> ruoli;


    public Post() {}
}
