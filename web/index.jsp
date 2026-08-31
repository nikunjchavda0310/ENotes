<%-- 
    Document   : index.jsp
    Created on : 8 Oct 2024, 8:47:12 am
    Author     : nikun
--%>

<%@page import="com.DB.DBConnect"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            .back-img {
                background: url("img/book.jpeg");
                width:100%;
                height:81vh;
                background-size: cover;
                background-repeat: no-repeat;
                background-position: center;

            }
        </style>
        <%@include file="all_component/allcss.jsp"%>
    </head>
    <body>
        <%@ include file="all_component/NewNavbar.jsp"%>
        

        <div class="container-fluid back-img">
            <div class="text-center" style="padding-top: 40px;">
                <h1 class="text-white"> <i class="fa fa-book" aria-hidden="true"></i> E Notes-Save Your Notes</h1>
                <a href="login.jsp" class="btn btn-light mt-3"> <i class="fa-solid fa-circle-user"></i> Login</a>
                <a href="register.jsp" class="btn btn-light mt-3 ml-3"> <i class="fa-solid fa-user-plus"></i> Register</a>
            </div>
        </div>

        <%@ include file="all_component/footer.jsp" %>
    </body>
</html>
