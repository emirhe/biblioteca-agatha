package com.emirhg.gestionebiblioteca.logica;

import com.emirhg.gestionebiblioteca.dao.LibroDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/*
Servlet per la cancellazione di un libro
    -Viene usato GET per semplicita
 */
@WebServlet(name = "LibroDeleteServlet", urlPatterns = {"/LibroDeleteServlet"})
public class LibroDeleteServlet extends HttpServlet {

    private final LibroDAO libroDao = new LibroDAO();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");

        int id;

        try {
            id = Integer.parseInt(idStr.trim());
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "ID non valido");
            response.sendRedirect(request.getContextPath() + "/LibroListServlet");
            return;
        }

        try {
            libroDao.delete(id);
            request.getSession().setAttribute("success", "Libro con id " + id + " eliminato!");
        } catch (RuntimeException e) {
            request.getSession().setAttribute("error", "Eliminazione fallita: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/LibroListServlet");

    }

    //il metodo si sta invocando con un bottone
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
