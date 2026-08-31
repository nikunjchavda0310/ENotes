package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            
            HttpSession session = request.getSession();
            session.removeAttribute("userD");
            
            HttpSession session2 = request.getSession();
            session.setAttribute("logoutMsg", "Logout Successfully..");
            response.sendRedirect("login.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
