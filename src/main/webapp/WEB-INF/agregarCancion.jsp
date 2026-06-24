<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<html>
<head>
    <title>Agregar Canción</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>

<body>

<div class="container">

    <h1>Agregar Canción</h1>

    <form:form modelAttribute="cancion"
               action="/canciones/procesa/agregar"
               method="POST">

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

        <button type="submit" class=" btn btn-agregar">Agregar ➕</button>

    </form:form>

    

    <a class="back-link" href="/canciones">
        Volver a lista de canciones
    </a>

</div>

</body>
</html>



<!-- modelAttribute="cancion"
     Conecta el formulario con el objeto Cancion del Controller.
     Spring usa este objeto para rellenar automáticamente los campos y luego recibir los datos del formulario.
-->

<!-- action="/canciones/procesa/agregar"
     Indica la ruta del Controller que va a recibir los datos del formulario.
     En este caso, llama al método @PostMapping("/canciones/procesa/agregar").
-->

<!-- method="POST"
     Envía los datos del formulario al servidor para crear un nuevo registro en la base de datos.
    
-->

<!-- form:input path="titulo"
     Conecta este input con el atributo "titulo" del objeto Cancion.
     Equivale a cancion.setTitulo(valorIngresado).
-->

<!-- form:errors path="titulo"
     Muestra los errores de validación del campo "titulo".
     Ejemplo: @NotBlank, @Size, etc.
-->

<!-- form:form
     Etiqueta principal de Spring MVC para formularios.
     Permite el binding automático entre el formulario y el objeto Java.
-->

<!--El path SIEMPRE debe coincidir con el nombre del atributo en la clase Java.-->

<!-- button type="submit"
     Envía el formulario al Controller.
     Ejecuta el método POST definido en "action".
-->

<!-- enlace /canciones
     Redirige a la lista de canciones (vista principal del CRUD).
-->