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

public class EditNoteServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Integer id = Integer.parseInt(request.getParameter("noteid"));
            String Title = request.getParameter("title");
            String Content = request.getParameter("content");
            
            PostDao dao = new PostDao(DBConnect.getConnection());
            boolean f = dao.PostUpdate(id, Title, Content);
            if(f)
            {
                System.out.println("Data Update Succefully");
                HttpSession session = request.getSession();
                session.setAttribute("updateMsg", "Notes Update Sucessfully");
                response.sendRedirect("ShowNotes.jsp");
            }
            else
            {
                System.out.println("Data Not Updated");
            }
            

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
