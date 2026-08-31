/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author nikun
 */
public class DBConnect {
     private static Connection con;
    
    public static Connection getConnection()
    {
        try {
            if(con==null)
            {
                Class.forName("com.mysql.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3308/enotes","root","Nikunj@0310");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
   
    
}
