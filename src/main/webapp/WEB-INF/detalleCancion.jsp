<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Detalle Canción</title>

<link rel="stylesheet" href="/css/styles.css">

</head>

<body>

<div class="container">

<h1>Detalle de la Canción</h1>

<!-- "cancion" es el nombre del atributo del Model (addAttribute en el Controller) y en el JSP se usa como ${cancion} sin comillas -->

<div class="detail-card">

    <p><strong>ID:</strong> ${cancion.id}</p>
    <p><strong>Título:</strong> ${cancion.titulo}</p>
    <p><strong>Artista:</strong> ${cancion.artista}</p>
    <p><strong>Álbum:</strong> ${cancion.album}</p>
    <p><strong>Género:</strong> ${cancion.genero}</p>
    <p><strong>Idioma:</strong> ${cancion.idioma}</p>

    <p><strong>Fecha creación:</strong> ${cancion.fechaCreacion}</p>
    <p><strong>Fecha actualización:</strong> ${cancion.fechaActualizacion}</p>
	
	</div>
    <br>

	
	<div class="actions">

	    <a href="/canciones/formulario/editar/${cancion.id}"
	       class="btn btn-edit">
	        Editar
	    </a>

	    <form class="btn-form"
	          action="/canciones/eliminar/${cancion.id}"
	          method="post">

	    <input type="hidden" name="_method" value="delete">

	    <button type="submit" class="btn btn-delete">
	            Eliminar
	    </button>

	    </form>

	    <a href="/canciones" class="btn btn-success">
	        Volver
	    </a>

	</div>
   


<!-- a href construye url dinamica que conecta con el controller-->
</body>
</html>

<!--
<form action  method="post">
    Se usa para enviar datos al servidor.
    simula al PUT o DELETE , aqui solo GET y POST

<input type="hidden" name="_method" value="put|delete">
    indica a Spring qué tipo de acción realmente queremos hacer.
    internamente pasa a  PUT o DELETE gracias a
    spring.mvc.hiddenmethod.filter.enabled=true. NO OLVIDAR agregarlo 
-->