
package com.servlet;

import com.DB.DBConnect;
import com.dao.PostDao;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


public class deleteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
            Integer noteid = Integer.parseInt(request.getParameter("note_id"));
            PostDao dao = new PostDao(DBConnect.getConnection());
           boolean f = dao.DeleteNotes(noteid);
           HttpSession session = null;
           if(f)
           {
                session = request.getSession();
                session.setAttribute("updateMsg", "Notes Delete Sucessfully");
                response.sendRedirect("ShowNotes.jsp");
           }
           else
           {
               
               session = request.getSession();
               session.setAttribute("WrongMsg", "Something Went Wrong In Server");
               response.sendRedirect("ShowNotes.jsp");
               
           }
            
        }

   
}
