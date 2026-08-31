/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.servlet;

import com.DB.DBConnect;
import com.dao.UserDao;
import com.user.UserDetails;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet{
    
    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse res)throws ServletException,IOException
    {
        
        String name = req.getParameter("fname");
        String email = req.getParameter("uemail");
        String password = req.getParameter("upassword");
        
        UserDetails us = new UserDetails();
        us.setName(name);
        us.setEmail(email);
        us.setPassword(password);
        
        UserDao dao = new UserDao(DBConnect.getConnection());
        boolean f = dao.addUser(us);
        HttpSession session;
        
        if(f)
        {
            
            session = req.getSession();
            session.setAttribute("reg-sucess", "Registration Sucessfully.. Login");
            res.sendRedirect("register.jsp");
            
        }
        else
        {
            
            session = req.getSession();
            session.setAttribute("failed-mag", "Something Went Wrong On Server");
            res.sendRedirect("register.jsp");
            
        }
        
        
        
        
    }
    
    
    
}
