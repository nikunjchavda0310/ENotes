<%-- 
    Document   : register
    Created on : 8 Oct 2024, 8:49:35 am
    Author     : nikun
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%@ include file="all_component/allcss.jsp"%>
        <style>
            .div-color{
                background-image: linear-gradient(to right top, #051937, #004d7a, #008793, #00bf72, #a8eb12);
                height: 500px;
            }

        </style>
    </head>
    <body>
        <%@ include file="all_component/Navbar.jsp"%>
        <div class="container-fluid div-color">
            <div class="row">
                <div class="col-md-4 offset-md-4">
                    <div class="card mt-4">
                        <div class="card-header text-center text-white  bg-custom">
                            <i class="fa-solid fa-user-plus fa-3x "></i>
                            <h4>Registeration</h4>
                        </div>


                        <%
                            String regMsg = (String) session.getAttribute("reg-sucess");
                            if (regMsg != null) {
                        %>
                            <div class="alert alert-success" role="alert">
                                <%= regMsg %>  <a href="login.jsp">Click Here</a>
                            </div>
                        <%
                            session.removeAttribute("reg-sucess");
                            }
                        %>
                        
                        
                        
                        <%
                            String failMsg = (String) session.getAttribute("failed-mag");
                            if (failMsg != null) {
                        %>
                            <div class="alert alert-danger" role="alert">
                                <%= failMsg %>
                            </div>
                        <%
                            session.removeAttribute("failed-mag");
                            }
                        %>

                        <div
                            class="card-body">

                            <form action="UserServlet" method="post">
                                <div class="form-group">
                                    <input
                                        type="text" class="form-control" id="exampleInputEmail1"
                                        aria-describedby="emailHelp" placeholder="Enter Your Name" name="fname">
                                </div>
                                <div class="form-group">
                                    <input
                                        type="email" class="form-control" id="exampleInputEmail1"
                                        aria-describedby="emailHelp" placeholder="Enter email" name="uemail">
                                </div>
                                <div class="form-group">
                                    <input
                                        type="password" class="form-control" id="exampleInputPassword1"
                                        placeholder="Password" name="upassword">
                                </div>

                                <button type="submit" class="btn btn-primary badge-pill btn-block">Register</button>
                            </form>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@ include file="all_component/footer.jsp" %>

    </body>
</html>
