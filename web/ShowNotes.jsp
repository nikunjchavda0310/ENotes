<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.PostDao"%>
<%@page import="com.user.Post"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    UserDetails user2 = (UserDetails) session.getAttribute("userD");
    if (user2 == null) {
        response.sendRedirect("login.jsp");
        session.setAttribute("Login-error", "Please Login");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Show Notes </title>
        <%@include file="all_component/allcss.jsp" %>
    </head>

    <%@include file="all_component/Navbar.jsp" %>
    <%        String update = (String) session.getAttribute("updateMsg");
        if (update != null) {%>

    <div class="alert alert-success" role="alert">
        <%= update%>
    </div>

    <%
            session.removeAttribute("updateMsg");
        }

    %>

    <%        String wrongMsg = (String) session.getAttribute("WrongMsg");
        if (wrongMsg != null) {
    %>

    <div class="alert alert-danger" role="alert">
        <%= wrongMsg%>
    </div>

    <%
            session.removeAttribute("WrongMsg");
        }
    %>

    <div class="container">

        <h2 class="text-center">All Notes</h2>
        <div class="row">
            <div class="col-md-12">
                <%        if (user2 != null) {
                        PostDao ob = new PostDao(DBConnect.getConnection());
                        List<Post> post = ob.getData(user2.getId());
                        for (Post po : post) {%>

                <div class="card mt-3">
                    <img alt="" src="img/img.png" style="max-width: 300px;" class="card-img-top mt-2 mx-auto">

                    <div class="card-body p-4">

                        <h5 class="card-title"><%= po.getTitle()%></h5>
                        <p><%= po.getContent()%></p>

                        <p>
                            <b class="text-success">Published By: <%= user2.getName()%></b><br>
                            <b class="text-primary"></b>
                        </p>

                        <p>
                            <b class="text-success">Published Date: <%= po.getDate()%></b><br>

                        </p>

                        <div class="container text-center mt-2">
                            <a href="deleteServlet?note_id=<%= po.getId()%>" class="btn btn-danger">Delete</a>
                            <a href="edit.jsp?note_id=<%=po.getId()%>" class="btn btn-primary">Update</a>
                        </div>
                    </div>
                </div>

                <%
                        }
                    }
                %>

            </div>
        </div>
    </div>


</html>
