package com.emirhg.gestionebiblioteca.logica;

import com.emirhg.gestionebiblioteca.dao.LibroDAO;
import com.emirhg.gestionebiblioteca.model.Libro;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;


/*
Servlet di ricerca:
    -GET/POST action=cercare : mostra il form di ricerca
    -GET/POSt action=cerca: esegue la ricerca per id, titolo o autore

Messaggi UX in sessione (success/error) gestiti da messagio.jsp

*/



@WebServlet(name = "LibroSearchServlet", urlPatterns = {"/LibroSearchServlet"})
public class LibroSearchServlet extends HttpServlet {

    private final LibroDAO libroDao = new LibroDAO();
    private final String pagListar = "/views/listar.jsp";
    private final String pagCercare = "/views/cercare.jsp";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        //prende il valor dei diversi metodi form in ogni jsp - default mostra il form
        String action = control(request.getParameter("action"), "cercare");

        switch (action) {

            case "cercare": //mostra il form
                request.getRequestDispatcher(pagCercare).forward(request, response);
                return;
            case "cerca": //esecuta il metodo cercare
                cerca(request, response);
                return;

            default:
                request.getSession().setAttribute("error", "Azione non valida");
                response.sendRedirect(request.getContextPath() + "/LibroSearchServlet?action=cercare");
                return;

        }

    }

    
    //Esegue la ricerca e visualizza risultati o torna al form con messagio
    private void cerca(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // convalida
        //valore che ingresa l'utente (id, titolo, autore)
        String by = control(request.getParameter("by"), "titolo");
        String valore = control(request.getParameter("valore"), request.getParameter("valore"));

        if (valore.isBlank()) {
            request.getSession().setAttribute("error", "Inserisce un valore di ricerca");
            response.sendRedirect(request.getContextPath() + "/LibroSearchServlet?action=cercare");
            return;
        }

        List<Libro> ricercaLibri = new ArrayList<>();

        try {
            switch (by) {
                case "id":
                    Integer id = Integer.valueOf(valore);
                    Libro libro = libroDao.findById(id);
                    if (libro != null) {
                        ricercaLibri.add(libro);
                    }
                    break;
                case "autore":
                    ricercaLibri = libroDao.findByAutore(valore);
                    break;
                default:
                    ricercaLibri = libroDao.findByTitolo(valore);
                    break;

            }

        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "L'ID deve essere numerico");
            response.sendRedirect(request.getContextPath() + "/LibroSearchServlet?action=cercare");
            return;
        }

        if (ricercaLibri.isEmpty()) {
            request.getSession().setAttribute("error", "Il libro non è stato trovato");
            response.sendRedirect(request.getContextPath() + "/LibroSearchServlet?action=cercare");
            return;
        }

        //fara vedere i risultati nella stessa tabella de la pagina listar
        request.setAttribute("libri", ricercaLibri);
        request.setAttribute("by", by);
        request.setAttribute("valore", valore);
        request.getRequestDispatcher(pagListar).forward(request, response);

    }

    //metodo per convalida
    private static String control(String s, String d) {
        return s == null ? d : s;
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
