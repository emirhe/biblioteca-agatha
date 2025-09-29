
package com.emirhg.gestionebiblioteca.logica;

import com.emirhg.gestionebiblioteca.dao.LibroDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/*
Servlet per mostrare l'elenco libri (READ-ALL)
-Ricupera tutti il libro del DAO
-forward verso il jps listar

*/

@WebServlet(name = "LibroListServlet", urlPatterns = {"/LibroListServlet"})
public class LibroReadServlet extends HttpServlet {
    
    private final LibroDAO libroDao = new LibroDAO();
    private final String pagListar = "/views/listar.jsp";           
  
   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
         //atributi da inviare alla pagina listar.jsp, utilizando il metodo le query
        request.setAttribute("libri", libroDao.listar());
        request.getRequestDispatcher(pagListar).forward(request, response);
    }

    
   
   
   

}
