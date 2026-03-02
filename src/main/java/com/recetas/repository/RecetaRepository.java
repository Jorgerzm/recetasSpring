package com.recetas.repository;

import com.recetas.entity.Receta;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface RecetaRepository extends JpaRepository<Receta, Integer> {

    List<Receta> findAllByOrderByIdAsc();
    List<Receta> findByNombreContainingIgnoreCase(String nombre);
    List<Receta> findByDificultadId(Integer dificultadId);

    @Query("SELECT r FROM Receta r JOIN FETCH r.dificultad d ORDER BY r.id ASC")
    List<Receta> findAllConDificultad();
}
