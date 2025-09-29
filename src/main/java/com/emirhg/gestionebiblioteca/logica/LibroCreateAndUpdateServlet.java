
package com.emirhg.gestionebiblioteca.logica;

import com.emirhg.gestionebiblioteca.dao.LibroDAO;
import com.emirhg.gestionebiblioteca.model.Genere;
import com.emirhg.gestionebiblioteca.model.Libro;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/*
Servlet responsabile della CREAZIONE e MODIFICA dei libri.
    -GET/POST con action=nuovo : mostra il form vuoto
    -GET/post CON action=modifica : carica il libro per id e mostra il form popolato
    
    -POST con action=salvare : valida input e persiste (INSERT/UPDATE)

NOTA:
i messagi utente (success/error) sono messi in "session" per essere letti
dal JSP messagio.jsp

*/



@WebServlet(name = "LibroCreateAndUpdateServlet", urlPatterns = {"/LibroCreateAndUpdateServlet"})
public class LibroCreateAndUpdateServlet extends HttpServlet {

    private final LibroDAO libroDao = new LibroDAO();    
    //variabile da utilizzare per redirezionare al jsp
    private final String pagNuovo = "/views/nuovo.jsp";
    
    
    
    /*
    Router centrale in base al parametro "action"
    Valori attessi: nuovo, modifica o salvare    
    */
    
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
             
        // convalida, se action non c'e, si mostra per default il form nuovo libro
        String action = request.getParameter("action");
        if(action==null) action ="nuovo";
        
         switch (action) {
            
            case "nuovo": //mostra il form vuoto
                nuovo(request, response);
                return;
            case "modifica": //mostra il form popolato
                modifica(request, response);
                return;
            case "salvare": //persiste (INSERT o UPDATE)
                salvare(request, response);
                return;
            default:
                request.getSession().setAttribute("error", "Azione non valida");
                response.sendRedirect(request.getContextPath() + "/LibroSearchServlet?action=listar");
                

        }
        
        
    }
    
    
    //Mostra il form per creare un nuovo libro    
     private void nuovo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        //Creare un modello vuoto per poter riutilizzare lo stesso JSP in nuovo o modifica
        request.setAttribute("libro", new Libro());
        request.getRequestDispatcher(pagNuovo).forward(request, response);
    }
     
    
    // Carica un libro per id e mostra il form compilato     
    private void modifica(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        int id = Integer.parseInt(request.getParameter("id"));

        Libro obj = libroDao.findById(id);

        if (obj != null) {
            request.setAttribute("libro", obj);
            request.getRequestDispatcher(pagNuovo).forward(request, response);
        } else {
            request.getSession().setAttribute("error", "id" + id + " non trovato");
            response.sendRedirect(request.getContextPath() + "/LibroListServlet?action=listar");
        }

    } 
    
    
    // fa una valutazione dei dati di input e salva (INSERT O UPDATE) 
    private void salvare(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        //read dei parametri del form
        Integer id = parseIntSafe(request.getParameter("id"));
        String titolo = request.getParameter("titolo");
        String autore = request.getParameter("autore");
        String isbn = request.getParameter("isbn");
        String dataStr = request.getParameter("dataPubblicazione"); // texto manual
        String editoriale = request.getParameter("editoriale");
        Integer edizione = parseIntSafe(request.getParameter("edizione"));
        String lingua = request.getParameter("lingua");
        String descrizione = request.getParameter("descrizione");
        String coverUrl = request.getParameter("coverUrl");
        Integer genereId = parseIntSafe(request.getParameter("genere"));

               
        
        
        //convalida del parametro genere       
        if (genereId == null) {
            request.setAttribute("errore", "Seleziona un genere");
            request.getRequestDispatcher(pagNuovo).forward(request, response);
            return;
        }
        
        //costruzione del modello libro        
        Libro obj = new Libro();
        obj.setId(id);
        obj.setTitolo(titolo);
        obj.setAutore(autore);
        obj.setIsbn(isbn);
        obj.setDataPubblicazione(java.time.LocalDate.parse(dataStr));
        obj.setEditoriale(editoriale);
        obj.setEdizione(edizione);
        obj.setLingua(lingua);
        obj.setDescrizione(descrizione);
        obj.setCoverUrl(coverUrl);
        
        Genere g = new Genere();
            g.setId(genereId);
            obj.setGenere(g);

        //Convalida Persistenza: INSERT se id==0, altrimenti UPDATE
        int result;

        if (obj.getId() == 0) {
            result = libroDao.creare(obj);
        } else {
            result = libroDao.modificare(obj);
        }

        //convalida
        if (result > 0) {
            request.getSession().setAttribute("success", "Libro salvato correttamente!");
            response.sendRedirect(request.getContextPath() + "/LibroListServlet?action=listar");
        } else {
            request.getSession().setAttribute("error", "Salvataggio non riuscito.");
            request.setAttribute("libro", obj);
            request.getRequestDispatcher(pagNuovo).forward(request, response);
        }

    }

    //metodo parse per i parametri int. torna null se vuoto o non numerico
    private static Integer parseIntSafe(String s) {
        try {
            return (s == null || s.isBlank()) ? null : Integer.valueOf(s.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    
   

}
