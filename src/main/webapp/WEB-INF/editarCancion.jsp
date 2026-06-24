<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Editar Canción</title>
<link rel="stylesheet" href="/css/styles.css">
</head>

<body>

<div class="container">
	
<h2>Editar Canción</h2>

<form:form 
modelAttribute="cancion"
action="/canciones/procesa/editar/${cancion.id}"
method="POST">
          

    <!-- Convierte el POST en PUT -->
    <input type="hidden" 
	name="_method" 
	value="put">

    <!-- Envía el id oculto -->
    <form:hidden path="id"/>

	 <p>
	        Título:
	        <form:input path="titulo"/>
	        <form:errors path="titulo"/>
	    </p>

	    <p>
	        Artista:
	        <form:input path="artista"/>
	        <form:errors path="artista"/>
	    </p>

	    <p>
	        Álbum:
	        <form:input path="album"/>
	        <form:errors path="album"/>
	    </p>

	    <p>
	        Género:
	        <form:input path="genero"/>
	        <form:errors path="genero"/>
	    </p>

	    <p>
	        Idioma:
	        <form:input path="idioma"/>
	        <form:errors path="idioma"/>
	    </p>

	    <button type="submit"
	            class="btn btn-actualizar">
	        Guardar
	    </button>

	</form:form>

	<div class="container-volver">
	    <a href="/canciones"
	       class="volver">
	       Volver a lista de canciones
	    </a>
	</div>

	</div>

</body>
</html>