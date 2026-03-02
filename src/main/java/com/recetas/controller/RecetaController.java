package com.recetas.controller;

import com.recetas.entity.Receta;
import com.recetas.service.RecetaService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/recetas")
public class RecetaController {

    private final RecetaService recetaService;

    public RecetaController(RecetaService recetaService) {
        this.recetaService = recetaService;
    }

    @GetMapping("/")
    public String inicio() {
        return "redirect:/recetas/mostrar";
    }

    @GetMapping("/mostrar")
    public String mostrar(Model model) {
        List<Receta> recetas = recetaService.obtenerTodasLasRecetas();
        model.addAttribute("recetas", recetas);
        model.addAttribute("paginaActiva", "mostrar");
        return "mostrar";
    }

    @GetMapping("/insertar")
    public String mostrarFormulario(Model model) {
        model.addAttribute("dificultades", recetaService.obtenerTodasLasDificultades());
        model.addAttribute("paginaActiva", "insertar");
        return "insertar";
    }

    @PostMapping("/insertar")
    public String insertarReceta(
            @RequestParam("nombre")      String  nombre,
            @RequestParam("dificultad")  Integer dificultadId,
            RedirectAttributes           redirectAttrs) {

        try {
            Receta guardada = recetaService.guardarReceta(nombre, dificultadId);
            redirectAttrs.addFlashAttribute("mensajeOk",
                "✔ Receta \"" + guardada.getNombre() + "\" guardada correctamente.");
        } catch (IllegalArgumentException | IllegalStateException e) {
            redirectAttrs.addFlashAttribute("mensajeError",
                "✖ Error al guardar: " + e.getMessage());
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("mensajeError",
                "✖ Error inesperado: " + e.getMessage());
        }

        return "redirect:/recetas/insertar";
    }
}
