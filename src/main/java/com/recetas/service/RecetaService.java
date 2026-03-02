package com.recetas.service;

import com.recetas.entity.Dificultad;
import com.recetas.entity.Receta;
import com.recetas.repository.DificultadRepository;
import com.recetas.repository.RecetaRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;


@Service
public class RecetaService {

    private final RecetaRepository    recetaRepository;
    private final DificultadRepository dificultadRepository;

    public RecetaService(RecetaRepository recetaRepository,
                         DificultadRepository dificultadRepository) {
        this.recetaRepository    = recetaRepository;
        this.dificultadRepository = dificultadRepository;
    }

    @Transactional(readOnly = true)
    public List<Receta> obtenerTodasLasRecetas() {
        return recetaRepository.findAllConDificultad();
    }

    @Transactional
    public Receta guardarReceta(String nombre, Integer dificultadId) {
        Optional<Dificultad> optDificultad = dificultadRepository.findById(dificultadId);
        if (optDificultad.isEmpty()) {
            throw new IllegalArgumentException(
                "No existe ninguna dificultad con id: " + dificultadId);
        }

        Receta receta = new Receta(nombre.trim(), optDificultad.get());
        return recetaRepository.save(receta);
    }
    
    @Transactional(readOnly = true)
    public List<Dificultad> obtenerTodasLasDificultades() {
        return dificultadRepository.findAll();
    }
    
}