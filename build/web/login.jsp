<%-- 
    Document   : login
    Created on : 8 Oct 2024, 8:48:32 am
    Author     : nikun
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%@ include file="all_component/allcss.jsp" %>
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
                            <h4>Login Page</h4>
                        </div>


                        <%
                            String InvalidMag = (String) session.getAttribute("login-fail");
                            if (InvalidMag != null) 
                            {
                            %>

                                <div class="alert alert-danger" role="alert">
                                    <%= InvalidMag %>
                                </div>
                            <%
                                session.removeAttribute("login-fail");
                            }
                            %>
                            
                            <%
                                String log =(String)session.getAttribute("logoutMsg");
                                if(log!=null)
                                {%>
                                <div class="alert alert-success" role="alert">
                                    <%= log %>
                                </div>
                            <%
                                session.removeAttribute("logoutMsg");
                                }
                                %>
                                
                                <%
                                String suc =(String)session.getAttribute("Login-error");
                                if(suc!=null)
                                {%>
                                <div class="alert alert-danger" role="alert">
                                    <%= suc %>
                                </div>
                            <%
                                session.removeAttribute("Login-error");
                                }
                                %>

                        <div
                            class="card-body">

                            <form action="loginServlet" method="post">
                                <div class="form-group">
                                    <input
                                        type="email" class="form-control" id="exampleInputEmail1"
                                        aria-describedby="emailHelp" placeholder="Enter email" name="email">
                                </div>
                                <div class="form-group">
                                    <input
                                        type="password" class="form-control" id="exampleInputPassword1"
                                        placeholder="Password" name="password">
                                </div>

                                <button type="submit" class="btn btn-primary badge-pill btn-block">Login</button>
                            </form>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%@ include file="all_component/footer.jsp" %>

    </body>
</html>
