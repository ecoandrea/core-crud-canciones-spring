package com.cristina.demo.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.cristina.demo.models.Cancion;
import com.cristina.demo.services.ServicioCanciones;

import jakarta.validation.Valid;

@Controller
public class ControladorCanciones {

	@Autowired
	private ServicioCanciones servicioCanciones;
	
	
	//Rutas
	
	//CORE MOSTRAR CANCIONES
	
	// mostrar lista
	@GetMapping("/canciones")
	public String desplegarCanciones(Model model) {
		List<Cancion> canciones = this.servicioCanciones.obtenerTodasLasCanciones();
		model.addAttribute("canciones", canciones);
		return "canciones.jsp";
	}
	
	// detalle
	@GetMapping("/canciones/detalle/{idCancion}")
	public String desplegarDetalleCancion(@PathVariable Long idCancion, Model model) {
	Cancion cancion = this.servicioCanciones.obtenerCancionPorId(idCancion);
	model.addAttribute("cancion", cancion);
	return "detalleCancion.jsp";
	}
	
	//CORE AGREGAR CANCIONES
	
	// mostrar formulario
	@GetMapping("/canciones/formulario/agregar")
	public String formularioAgregarCancion(@ModelAttribute("cancion") Cancion cancion) {
		return "agregarCancion.jsp";
		
	}
	
	//procesar formulario
	@PostMapping("/canciones/procesa/agregar")
	public String procesarAgregarCancion(@Valid @ModelAttribute("cancion") Cancion cancion, BindingResult validacion) {
		if(validacion.hasErrors()) {
		return "agregarCancion.jsp";
	}
	
    servicioCanciones.agregarCancion(cancion);
	return "redirect:/canciones";
}
	
	
	//CORE ACTUALIZAR CANCION
	
	//mostrar formulario editar
	@GetMapping("/canciones/formulario/editar/{idCancion}")
	public String formularioEditarCancion(@PathVariable Long idCancion, Model model) {
		Cancion cancion = this.servicioCanciones.obtenerCancionPorId(idCancion);
		model.addAttribute("cancion", cancion);
		return "editarCancion.jsp";
	}
  
	
	//procesar editar
	
	@PutMapping("/canciones/procesa/editar/{idCancion}")
	public String procesarEditarCancion(
	        @PathVariable Long idCancion,
	        @Valid @ModelAttribute("cancion") Cancion cancion,
	        BindingResult validacion,
	        Model model) {

	    if (validacion.hasErrors()) {
	        // recargar datos correctamente
	        cancion.setId(idCancion);
	        model.addAttribute("cancion", cancion);

	        // REDIRECCIONA al GET (evita el 405 si usuario deja un dato en blanco al actualizar)
	        return "redirect:/canciones/formulario/editar/" + idCancion;
	    }

	    cancion.setId(idCancion);
	    servicioCanciones.actualizarCancion(cancion);

	    return "redirect:/canciones";
	}
	
	//CORE ELIMINAR CANCION
	
	//eliminar
	 @DeleteMapping("/canciones/eliminar/{idCancion}")
	public String procesarEliminarCancion(@PathVariable Long idCancion) {
	this.servicioCanciones.eliminarCancion(idCancion);
	
	return "redirect:/canciones";
}
	
}




//@Controller indica que es controlador MVC (jsp
//@Autowired inyecta el servicio
//Model model sirve para mandar datos a jsp
//@PathVariable para buscar por {id}
//@ModelAttribute permite que Spring cree o rellene un objeto (como Cancion) con los datos del formulario y lo comparta con la vista.
//@Valid activa las validaciones que agregaste en la entidad
//@BindingResult guarda los errores de validación



//model.addAttribute guarda la variable canciones dentro del Model con el nombre canciones
//"canciones" es nombre jsp , canciones es la variable




