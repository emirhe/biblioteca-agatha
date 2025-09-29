/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.emirhg.gestionebiblioteca.dao;

/**
 *
 * @author Emir Hernandez
 */
public class TestJDBC {
    public static void main(String[] args) {
        
        var dao = new LibroDAO();
        var list = dao.listar();
        System.out.println("Libri = " + list.size());
        if (!list.isEmpty()){
            var p = list.get(0);
            System.out.println("First: id=" + p.getId() + " titolo=" + p.getTitolo());
        }      
        
               
        
    }
}
