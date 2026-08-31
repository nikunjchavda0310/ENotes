<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    UserDetails user2 = (UserDetails)session.getAttribute("userD");
    if(user2==null)
    {
        response.sendRedirect("login.jsp");
        session.setAttribute("Login-error", "Please Login");
    }
    %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%@include file="all_component/allcss.jsp" %>
    </head>
    <body>
        
        <div class="container-fluid">
        <%@include file="all_component/Navbar.jsp" %>
            
            <div class="card py-5">
                <div class="card-body text-center">
                    <img src="img/img.png" class="img-fluid mx-auto" style="max-width: 300px;"/>
                    <h1>START THINKING YOUR NOTES</h1>
                    <a href="addNotes.jsp" class="btn btn-outline-primary">Start Here</a>
                </div>
            </div>
        </div>
        <%@include file="all_component/footer.jsp" %>
    </body>
</html>
