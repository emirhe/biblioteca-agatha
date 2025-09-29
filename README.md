# Gestione Biblioteca Agatha (JSP + Servlets + JDBC)

Applicazione web **CRUD** per la gestione di una biblioteca: inserimento, modifica, eliminazione, visualizzazione e ricerca di libri (per ID, titolo, autore).  
Stack: **Java 21**, **Jakarta Servlet 6 / JSP**, **JSTL 3**, **Tomcat 10.1**, **MySQL**, **Maven**.

![Java](https://img.shields.io/badge/Java-21-blue)
![Maven](https://img.shields.io/badge/Maven-3.9-orange)
![Tomcat](https://img.shields.io/badge/Tomcat-10.1.x-yellow)
![MySQL](https://img.shields.io/badge/MySQL-8.x-lightgrey)

## Stack tecnico

- **Java 21**
- **Apache Tomcat 10.1.x** (Jakarta EE 10)
- **JSP + JSTL**
- **Servlet (jakarta.servlet)**
- **JDBC puro** con **MySQL**
- **Apache DBCP2** (pool di connessioni)
- **Bootstrap 5** + css personalizzato

## Funzionalità
- Home con menu di navigazione.
- Lista libri con tabella responsive e miniature delle cover.
- Inserimento e modifica libro (form unico riutilizzato).
- Eliminazione libro con conferma.
- Ricerca per **ID**, **Titolo**, **Autore** (risultati riutilizzano la tabella di lista).
- Fallback lato client per cover non valide → mostra `no-cover.png`.

## Screenshots app
![Inizio](docs/img/home-menu.png)
*Pagina iniziale con menu*

![Lista Libri](docs/img/list-libri.png)
*Tabella dei libri con azione modifica & elimina*

![Form Libro](docs/img/form-new&edit-libro.png)
*Form per aggiungere / modificare libro*

![Form Cerca](docs/img/cerca-libro.png)
*Form per cercare un libro*



## Configurare database MySQL (opzionale)
```sql
CREATE DATABASE biblioteca_agatha;
CREATE USER IF NOT EXISTS 'agatha'@'localhost' IDENTIFIED BY 'SostituisciLaPassword';
GRANT ALL PRIVILEGES ON biblioteca_agatha.* TO 'agatha'@'localhost';
FLUSH PRIVILEGES;
```

## Configurare credenziali

- Copiare il file di esempio:
```bash
cp src/main/resources/config.properties.example src/main/resources/config.properties
```
- Modificare `config.properties` con le proprie credenziali MySQL:
```properties
DB_HOST=localhost
DB_PORT=3306
DB_NAME=biblioteca_agatha
DB_USER=agatha
DB_PASSWORD=********

# URL consigliata per sviluppo locale (evita l’errore "Public Key Retrieval is not allowed")
DB_URL=jdbc:mysql://localhost:3306/biblioteca_agatha?serverTimezone=Europe/Rome&allowPublicKeyRetrieval=true&sslMode=DISABLED&useUnicode=true&characterEncoding=utf8

```

## Script SQL
### Esempio di importazione schema e dati
```bash
mysql -u agatha -p biblioteca_agatha < docs/sql/schema_agatha.sql
mysql -u agatha -p biblioteca_agatha < docs/sql/seed_agatha.sql
```

## Struttura del progetto

```
src/
 └── main/
     ├── java/
     │   └── com.emirhg.gestionebiblioteca/
     │       ├── config/
     │       │   └── ConnectionDataBase.java
     │       ├── dao/
     │       │   ├── LibroDAO.java
     │       │   └── Repositorio.java
     │       ├── logica/
     │       │   ├── LibroCreateAndUpdateServlet.java
     │       │   ├── LibroDeleteServlet.java
     │       │   ├── LibroReadServlet.java
     │       │   └── LibroSearchServlet.java
     │       └── model/
     │           ├── Genere.java
     │           └── Libro.java
     └── webapp/
         ├── componenti/
         │   └── messagio.jsp
         ├── views/
         │   ├── cercare.jsp
         │   ├── listar.jsp
         │   └── nuovo.jsp
         ├── img/
         │   ├── no-cover.png
         │   └── pexels-pixabay-159711.jpg
         ├── index.jsp
         └── styles.css
```


## Routing & Pagine

-	Home: /index.jsp
-	Elenco: LibroReadServlet → /views/listar.jsp
-	Nuovo/Modifica: LibroCreateAndUpdateServlet
    -	GET ?action=nuovo → form vuoto (/views/nuovo.jsp)
    -	GET ?action=modifica&id=... → form precompilato
    -	POST ?action=salvare → salva e redirect all’elenco
-	Cancellazione: LibroDeleteServlet?id=... → redirect all’elenco
-	Ricerca: LibroSearchServlet
    -	GET ?action=cercare → /views/cercare.jsp (form)
    -	GET/POST ?action=cerca&by=(id|titolo|autore)&valore=...
        -	se risultati → forward a /views/listar.jsp
        - se nessun risultato → messaggio in sessione + redirect al form



## Autore
Emir Hernandez
- Progetto didattico - sviluppo di applicazioni web con Java

## Licenza
![License: MIT](https://img.shields.io/badge/License-MIT-green)
- Uso didattico utilizzo libero per fini accademici e di apprendimento


