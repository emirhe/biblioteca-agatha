

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%-- 
Form per la ricerca.
"by" viene utilizzato per definire la ricerca, sia per "id, titolo o autore"
"valore" si utilizza come chiave della ricerca. Quello che inserisce l'utente nel input
--%>




<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="styles.css" />
        <title>Form Cerca</title>
    </head>
    <body class="body-form" style="margin-top:10vh">       
        
        <div class="container mt-4">
            <div class="card mx-auto" style="max-width: 720px">

                <div class="card-body">                                    

                    <h3 class="page_title">Cerca Libro</h3>
                    <p>Scegli il criterio e inserisci il valore da cercare.</p>
                    <hr />
                    
                    <jsp:include page="../componenti/messagio.jsp" />
                    
                    <form action="LibroSearchServlet" method="GET" class="row gy-3">
                        <div class="col-12 col-md-4">
                            <label>Cerca per:</label>
                            <select name="by" class="form-select" id="by" required="">
                                <option value="id">ID</option>
                                <option value="titolo">Titolo</option>
                                <option value="autore">Autore</option>
                            </select>
                        </div>
                        
                        <div class="col-12 col-md-8">
                            <label>Valore da cercare:</label>
                            <input class="form-control" name="valore" id="valore" type="text" placeholder="Scrivi il valore" required="">
                            
                        </div>                        
                        <div><p style="font-size: 12px" color="#ccc">Se hai scelto "ID" scrivi un numero</p></div>
                         <hr />
                        <div class="col-12 d-flex justify-content-between">                           

                            <button type="button" class="btn btn-secondario btn-sm"
                                    onclick="location.href = 'index.jsp'">
                                <i class="fa fa-ban"></i> Annulla
                            </button>

                            <input type="hidden" name="action" value="cerca">
                            <button type="submit" class="btn btn-primario btn-sm">
                                <i class="fa fa-search"></i>Cerca
                            </button> 

                        </div>
                    </form>
                        
                </div>
            </div>
        </div>
        
    </body>
</html>
