<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Lista de Canciones</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>

<body>

<div class="container">

    <h1>Lista de Canciones</h1>

    <table>

        <tr>
            <th>Título</th>
            <th>Artista</th>
            <th>Detalle</th>
        </tr>

        <c:forEach items="${canciones}" var="c">
<!--"${canciones}" viene del addAttribute, es el canciones con comillas del controller -->
<!--var="c" es cada una de las canciones-->
          <tr>
                <td>${c.titulo}</td>
                <td>${c.artista}</td>
                <td>
                    <a href="/canciones/detalle/${c.id}">Detalle</a>
                </td>
            </tr>

        </c:forEach>

    </table>

  

	<div class="center-btn">
	    <a href="/canciones/formulario/agregar" class="btn btn-success">
	        Agregar Canción
	    </a>
	</div>
	<!--Si se usara un <buton> tendríamos que hacerlo dentro de un form -->

</div>

</body>
</html>