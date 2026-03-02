package com.recetas.repository;

import com.recetas.entity.Dificultad;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;


@Repository
public interface DificultadRepository extends JpaRepository<Dificultad, Integer> {
}
