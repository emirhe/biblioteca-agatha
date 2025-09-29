

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%-- 
Form riutilizzato per "Nuovo" (creazione di un libro) e "Modifica"
Se request prende un attributo "libro" ed è valorizzato, precompila i campi
--%>





<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="styles.css" />
        <title>Form Libro</title>
    </head>
    <body class="body-form">
        <div class="container mt-3">
            <div class="card form-card">

                <div class="card-body">
                    <!-- titolo dinamico per riutilizzare la pagina in modifica
                    faccendo una validazione-->                   

                    <h3 class="page_title">${libro.id == 0 ? "Nuovo":"Modifica"} Libro</h3>
                    <p>Compila i campi obbligatori e salva.</p>
                    <hr />


                    <form action="LibroCreateAndUpdateServlet" method="POST">
                        <div class="mb-3">
                            <label>Titolo *</label>
                            <input value="${libro.titolo}" name="titolo" type="text" maxlength="200" class="form-control" required="" placeholder="Inserisci il titolo del libro">
                        </div>
                        <div class="mb-3">
                            <label>Autore *</label>
                            <input value="${libro.autore}" name="autore" type="text" maxlength="150" class="form-control" required="" placeholder="Inserisci l'autre del libro">
                        </div>
                        <div class="mb-3">
                            <label>ISBN *</label>
                            <input value="${libro.isbn}" name="isbn" type="text" maxlength="50" class="form-control" required="" placeholder="Es. 9788804491185">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Data Pubblicazione</label>
                            <input value="${libro.dataPubblicazione}" name="dataPubblicazione" type="date" class="form-control" inputmode="numeric" placeholder="yyyy-MM-dd" >
                        </div>
                        <div class="mb-3">
                            <label>Editoriale</label>
                            <input value="${libro.editoriale}" name="editoriale" type="text" maxlength="200" class="form-control" placeholder="Inserisci l'editoriale">
                        </div>
                        <div class="mb-3">
                            <label>Edizione</label>
                            <input value="${libro.edizione}" name="edizione" type="number" class="form-control" placeholder="Numero edizione">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Lingua</label>
                            <select name="lingua" class="form-select" aria-label="Default select example">
                                <option value="">-- selezionare --</option>
                                <option value="it" ${libro.lingua == 'it' ? 'selected' : ''}>Italiano</option>
                                <option value="es" ${libro.lingua == 'es' ? 'selected' : ''}>Spagnolo</option>
                                <option value="en" ${libro.lingua == 'en' ? 'selected' : ''}>Inglese</option>                                
                            </select>
                        </div>
                        <div class="mb-3">
                            <label>Descrizione</label>
                            <input value="${libro.descrizione}" name="descrizione" type="text" class="form-control" placeholder="Breve descrizione del libro">
                        </div>
                        <div class="mb-3">
                            <label>Cover Url</label>
                            <input  value="${libro.coverUrl}" name="coverUrl" type="text" class="form-control" placeholder="incolla un link http/https a un’immagine">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Genere</label>
                            <select name="genere" class="form-select" aria-label="Default select example">
                                <option value="">-- selezionare --</option>
                                <option value="1" ${libro.genere != null && libro.genere.id == 1 ? 'selected' : ''}>Narrativa storica</option>
                                <option value="2" ${libro.genere != null && libro.genere.id == 2 ? 'selected' : ''}>Sviluppo software</option>
                                <option value="3" ${libro.genere != null && libro.genere.id == 3 ? 'selected' : ''}>Algoritmo</option>
                                <option value="4" ${libro.genere != null && libro.genere.id == 4 ? 'selected' : ''}>Realismo magico</option>
                            </select>
                        </div>
                            <hr />
                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <!-- questo campo input nascosto con nome "id"
                            serve per ricuperare il id del oggetto sempre, 
                            cosi possiamo fare una
                            valutazione nel servlet nel metodo "salvare"
                            -->
                            <input type="hidden" name="id" value="${libro.id}">

                            <button type="button" class="btn btn-secondario btn-sm" aria-label="Annulla"
                                    onclick="location.href = 'index.jsp'">
                                <i class="fa fa-ban"></i> Annulla
                            </button>

                            <input type="hidden" name="action" value="salvare">
                            <button type="submit" class="btn btn-primario btn-sm" aria-label="Salva libro">
                                <i class="fa fa-save"></i>Salva Libro
                            </button> 

                        </div>
                    </form>
                </div>
            </div>
        </div>
    </body>
</html>
