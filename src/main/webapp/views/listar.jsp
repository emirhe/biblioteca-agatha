

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%--
Tabella con l'elenco libri.
Viene riutilizzata per visualizzare i risultati di ricerca
La collona "Cover url" mostra l'immagine se "coverUrl" è valorizzato,
altrimenti usa un placeholder locale
--%>




<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
        <link rel="stylesheet" href="styles.css" />
        <title>Libri</title>
    </head>
    <body>
        <!-- Definisci il URL del placeholder per evitare errori di caricamento -->
        <c:url value="img/no-cover.png" var="noCover"/>

        <main class="main-wrapper">
            <div class="container mt-4">
                <div class="card">
                    <div class="card-body">
                        <h3 class="page_title">Elenco libri: Biblioteca Agatha</h3>
                        <p>Qui trovi tutti i libri presenti nel catalogo.</p>
                        <hr /> 

                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <div>
                                <button type="button" class="btn btn-primario btn-sm"
                                        onclick="location.href = 'LibroCreateAndUpdateServlet?action=nuovo'">
                                    <i class="fa fa-plus-circle"></i> Aggiungi un Libro
                                </button>

                                <button type="button" class="btn btn-secondario btn-sm"
                                        onclick="location.href = 'LibroSearchServlet?action=cercare'">
                                    <i class="fa fa-search"></i> Cerca un Libro
                                </button>
                            </div>

                            <button type="button" class="btn btn-secondario btn-sm"
                                    onclick="location.href = 'index.jsp'">
                                <i class="fa fa-home"></i> Torna alla home
                            </button>                           

                        </div>



                        <jsp:include page="../componenti/messagio.jsp" />

                        <div class='table-responsive'>
                            <table class="table align-middle table-light table-hover table-bordered table-striped mt-2">
                                <caption>Elenco libri – Data Base Biblioteca Agatha</caption>
                                <thead class="table-info">
                                    <tr>
                                        <th scope="col">ID</th>                    
                                        <th scope="col">Titolo</th>                    
                                        <th scope="col">Autore</th>                    
                                        <th scope="col">ISBN</th>                    
                                        <th scope="col">Data</th>                    
                                        <th scope="col">Editore</th>                    
                                        <th scope="col">Edizione</th>                    
                                        <th scope="col">Lingua</th>                    
                                        <th scope="col">Descrizione</th>                    
                                        <th scope="col">Cover</th>                    
                                        <th scope="col">Genere</th>
                                        <th scope="col">Azioni</th>    

                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${libri}" var="item">
                                        <tr>
                                            <td>${item.id}</td>
                                            <td>${item.titolo}</td>
                                            <td>${item.autore}</td>
                                            <td>${item.isbn}</td>
                                            <td>${item.dataPubblicazione}</td>
                                            <td>${item.editoriale}</td>
                                            <td>${item.edizione}</td>
                                            <td>${item.lingua}</td>
                                            <td>${item.descrizione}</td>
                                            <td>
                                                <!-- codice per visualizzare img cover tramite url -->
                                                <c:choose>                                            
                                                    <c:when test="${empty item.coverUrl}">
                                                        <img src="${noCover}"
                                                             alt="Senza cover"
                                                             class="thumb"
                                                             style= "width:80px; height:110px;object-fit:cover;"                                                 
                                                        </c:when>
                                                        <c:otherwise>
                                                            <a href="${item.coverUrl}" target="_blank" rel="noopener">
                                                            <img
                                                                src="${item.coverUrl}"
                                                                alt="${item.titolo}"
                                                                class="thumb"
                                                                style= "width:80px; height:110px; object-fit:cover; border-radius:6px;"                                                  
                                                                loading="lazy"
                                                                referrerpolicy="no-referrer"
                                                                onerror="this.onerror=null;this.src='${noCover}';">
                                                        </a>
                                                    </c:otherwise>
                                                </c:choose>                                        

                                            </td>
                                            <td>${item.genere.getNome()}</td>
                                            <td>
                                                <div class="d-flex justify-content-between align-items-center mt-3">
                                                    <button type="button" class="btn btn-edit btn-sm" title="Modifica libro ${item.titolo}"
                                                            onclick="location.href = 'LibroCreateAndUpdateServlet?action=modifica&id=${item.id}'">
                                                        <i class="fa fa-edit"></i>
                                                    </button>


                                                    <button type="button" class="btn btn-delete btn-sm" title="Elimina libro ${item.titolo}"
                                                            onclick="if (confirm('Sei sicuro di volere eliminare il libro con id ${item.id}? L’operazione non può essere annullata.')) {
                                                                        window.location.href = '${pageContext.request.contextPath}/LibroDeleteServlet?id=${item.id}';
                                                                                }">
                                                        <i class="fa fa-trash"></i>
                                                    </button>
                                                </div>


                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${libri.size() == 0}">
                                        <tr>
                                            <td colspan="12">Nessun libro presente.</td>
                                        </tr>                    
                                    </c:if>
                                </tbody>
                            </table>
                        </div>




                    </div>
                </div>
            </div>
        </main>

        <!-- convalida per sapere se il url della cover, veramente fa vedere una immagine -->
        <script>
            document.addEventListener('load', function (e) {
                const img = e.target;
                if (img.tagName === 'IMG') {
                    if (!img.naturalWidth || img.naturalWidth <= 1 || img.naturalHeight <= 1) {
                        img.src = '<c:url value="img/no-cover.png"/>';
                    }
                }
            }, true);
        </script>

    </body>
</html>

