package com.cristina.demo.services;

import java.util.List;
//import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.cristina.demo.models.Cancion;
import com.cristina.demo.repositories.RepositorioCanciones;

@Service
public class ServicioCanciones {

	@Autowired
	private  RepositorioCanciones repositorioCanciones;
	
	// Obtener todo
	public List<Cancion> obtenerTodasLasCanciones() {
		return repositorioCanciones.findAll();
	}
	
	
	 // Obtener  por id
	public Cancion obtenerCancionPorId(Long id) {
	    return repositorioCanciones.findById(id).orElse(null);
	}
	
	
	//Agregar
	public Cancion agregarCancion(Cancion cancion) {
		return repositorioCanciones.save(cancion);
	}
	
	//Actualizar
	
	 public Cancion actualizarCancion(Cancion cancion) {
	       return repositorioCanciones.save(cancion);
	    }
	 
	 //Eliminar
	 
	 public void eliminarCancion(Long id) {
	        repositorioCanciones.deleteById(id);
	    }
	

	
}


//@Service indica que esta clase contiene lógica de negocio
//@Autowired inyecta el repositorio automáticamente
//findById(id) devuelve la canción,  si no un null

//con esto se tiene una capa de servicio lista para usar en  Controller

//save() crea y actualiza en DB y devuelve el objeto guardado

//eliminar es void pq metodo no necesita devolver nada




//otra opcion para 	Obtener canción por id
//public Optional<Cancion> obtenerPorId(Long id) {
//return repositorioCanciones.findById(id);
//Si usas Optional, en el controlador o servicio debes manejarlo