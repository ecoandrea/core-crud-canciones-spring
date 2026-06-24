package com.cristina.demo.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.cristina.demo.models.Cancion;

@Repository
public interface RepositorioCanciones extends CrudRepository<Cancion, Long>{

	List<Cancion> findAll();
}


//@Repository se usa para indicar que la interfaz accede a la base de datos y permite que Spring la detecte y maneje automáticamente como componente de persistencia.

//Spring Data ya tiene findAll() en CrudRepository pero  aquí se redefine para que devuelva List en vez de Iterable.
//Spring  lo trae por defecto, pero lo agrego porque  lo piden

//Cancion indica la entidad que maneja el repositorio (la tabla/modelo).
//Long indica el tipo de dato de la clave primaria (@Id) de esa entidad.
//Siempre se  pone la entidad que se quiere manejar
//Y el tipo del @Id de esa entidad