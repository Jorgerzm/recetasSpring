package com.recetas.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

@Entity
@Table(name = "Recetas")
public class Receta {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;

    @NotBlank(message = "El nombre no puede estar vacío")
    @Size(max = 100, message = "El nombre no puede superar 100 caracteres")
    @Column(name = "nombre", nullable = false, length = 100)
    private String nombre;

    @NotNull(message = "Debe seleccionar una dificultad")
    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "FK_dificultad", nullable = false)
    private Dificultad dificultad;

    public Receta() {}

    public Receta(String nombre, Dificultad dificultad) {
        this.nombre     = nombre;
        this.dificultad = dificultad;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public Dificultad getDificultad() { return dificultad; }
    public void setDificultad(Dificultad dificultad) { this.dificultad = dificultad; }

    @Override
    public String toString() {
        return "Receta{id=" + id + ", nombre='" + nombre + "', dificultad=" + dificultad + "}";
    }
}
