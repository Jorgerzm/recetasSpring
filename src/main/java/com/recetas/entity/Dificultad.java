package com.recetas.entity;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "Dificultades")
public class Dificultad {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;

    @Column(name = "dificultad", nullable = false, length = 20)
    private String dificultad;

    @OneToMany(mappedBy = "dificultad", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Receta> recetas;

    public Dificultad() {}

    public Dificultad(String dificultad) {
        this.dificultad = dificultad;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getDificultad() { return dificultad; }
    public void setDificultad(String dificultad) { this.dificultad = dificultad; }

    public List<Receta> getRecetas() { return recetas; }
    public void setRecetas(List<Receta> recetas) { this.recetas = recetas; }

    @Override
    public String toString() {
        return "Dificultad{id=" + id + ", dificultad='" + dificultad + "'}";
    }
}
