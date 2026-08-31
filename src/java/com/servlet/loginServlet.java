/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.servlet;

import com.DB.DBConnect;
import com.dao.UserDao;
import com.user.UserDetails;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author nikun
 */
@WebServlet
public class loginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            UserDetails us = new UserDetails();
            us.setEmail(email);
            us.setPassword(password);
            
            UserDao dao = new UserDao(DBConnect.getConnection());
            UserDetails user = dao.loginUser(us);
            
            if(user!=null)
            {
                HttpSession session= request.getSession();
                session.setAttribute("userD", user);
                
                response.sendRedirect("home.jsp");
            }
            else
            {
                HttpSession session = request.getSession();
                session.setAttribute("login-fail", "Invalid Uaername Or Password");
                response.sendRedirect("login.jsp");
            }
        
    }

    
    

    

}
