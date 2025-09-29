
package com.emirhg.gestionebiblioteca.dao;

import java.util.List;


public interface Repositorio<T> { 
    
    List<T> listar() throws Exception;    

    int creare(T t) throws Exception;
    
    int modificare(T t) throws Exception;

    int delete(int id) throws Exception;
    
    T findById(int id) throws Exception;    
      
    List<T> findByTitolo(String q) throws Exception;
    
    List<T> findByAutore(String q) throws Exception; 
    
    /*
    Contratto generico per operazioni CRUD sull'entità Libro
    Implementato da LibroDAO
    
    Metodi principali:
    -listar():
        Restituisce tutti i libri (Read)
    -creare(Libro):
        Inserisce libri (Create)
    -modificare(Libro):
        Agggiorna libri (Update)
    -delete(int):
        Elimina per id
    
    Metodi extra:
        -findById(int):
            Restituisce un libro per id
        -findByTitolo(String):
            Restituisce un libro per titolo
        -findByAutore(String):
            Restituisce un libro per autore
    
    
    */
    
    
}
