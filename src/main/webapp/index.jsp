
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <title>Gestionale Biblioteca Agatha</title>
    <link rel="stylesheet" href="styles.css" />
</head>

<body>
    <main class="main-wrapper">

        <section>
            <div id="hero">
                <h1>Biblioteca Agatha</h1>
            </div>
        </section>

        <section class="card-p">
            <h2 class="card_title">Benvenuto alla piattaforma di gestione biblioteca</h2>
            <h3>Gestisci i libri: aggiungi, modifica, cerca e consulta l’elenco.</h3>

            <div>
                <nav class="navigation">
                    <ul class="navigation_list">
                        <li class="navigation_item"><a class="navigation_link" href="LibroListServlet"
                                aria-label="link alla lista libri">
                                <i class="fa fa-book"></i>
                                Vai all’elenco</a></li>
                        <li class="navigation_item">
                            <a class="navigation_link" href="LibroCreateAndUpdateServlet?action=nuovo"
                                arial-label="enlace a la pagina con todos los trabajos realizados">
                                <i class="fa fa-plus-circle"></i>
                                Aggiungi un libro</a>
                        </li>
                        <li class="navigation_item">
                            <a class="navigation_link" href="LibroSearchServlet?action=cercare"
                                arial-label="enlace a la pagina con todos los trabajos realizados">
                                <i class="fa fa-search"></i>
                                Cerca un libro</a>
                        </li>
                    </ul>
                </nav>
            </div>
           
        </section>


    </main>
     <footer>
        Gestione Biblioteca by Emir Hernandez @2025
     </footer>
</body>

</html>