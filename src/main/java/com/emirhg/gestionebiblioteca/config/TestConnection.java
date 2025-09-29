/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.emirhg.gestionebiblioteca.config;

import java.sql.Connection;

/**
 *
 * @author Emir Hernandez
 */
public class TestConnection {
    public static void main(String[] args)  {
        
        try(Connection cn = ConnectionDataBase.getConnection()){
            System.out.println("OK: successful connection = " + cn.getMetaData().getURL());
        } catch (Exception e){
            e.printStackTrace();
        }
          
    }
    
}
