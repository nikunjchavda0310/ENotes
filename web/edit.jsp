<%@page import="com.user.Post"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.PostDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Page</title>
        <%@include file="all_component/allcss.jsp" %>
    </head>
    <body>
        <%
            Integer noteid=Integer.parseInt(request.getParameter("note_id"));
            
            PostDao post = new PostDao(DBConnect.getConnection());
            Post p =post.getDataById(noteid);
        %>
        <div class="container-fluid">
            <%@include file="all_component/Navbar.jsp" %>
            <h1 class="text-center mt-3">Edit Your Notes</h1>
            <div class='container'>
                <div class="row">
                <div class="col-md-12">
                    <form action="EditNoteServlet" method="POST">
                        <input type="hidden" value="<%=noteid%>" name="noteid"/>
                        <div class="form-group">
                            
                            
                            <label for="exampleInputEmail1">Enter Title</label>
                            <input type="text" class="form-control" name="title" value="<%= p.getTitle() %>" id="exampleInputEmail1" required aria-describedby="emailHelp" >
                           </div>
                        <div class="form-group">
                             <label for="exampleInputEmail1">Enter Content</label>
                           
                             <textarea rows="8" cols="" class="form-control" name="content" required><%= p.getContent() %></textarea>
                            
                        </div>
                        <div class="container text-center"> 
                            
                        <button type="submit" class="btn btn-primary text-center">Add Notes</button>
                        </div>
                    </form>
                </div>
            </div>
            </div>
        </div>
            
            <%@include file="all_component/footer.jsp" %>
    </body>
</html>
 