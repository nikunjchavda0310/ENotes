
package com.servlet;

import com.DB.DBConnect;
import com.dao.PostDao;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


public class AddNotesServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int uid = Integer.parseInt(request.getParameter("uid"));
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        
        PostDao dao = new PostDao(DBConnect.getConnection());
        boolean f = dao.AddNotes(title, content, uid);
        if(f)
        {
            System.out.println("Data Insert Success");
            response.sendRedirect("ShowNotes.jsp");
        }
        else
        {
            System.out.println("Data Not Inserted");
        }
    }

    
}
