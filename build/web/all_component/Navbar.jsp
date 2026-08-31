<%@page import="com.user.UserDetails"%>
<style>
    .bg-custom {
        background: purple;
    }

    .navbar .nav-item .nav-link{
        font-size: 20px;
        color: white
    }

    .navbar-custom .nav-item:hover .nav-link{
        background: white;
        color: black;
        border-radius: 10px;
    }


</style>

<nav class="navbar navbar-expand-lg navbar-dark bg-custom navbar-custom">
    <a class="navbar-brand" href="#"><i class="fa fa-book" aria-hidden="true"></i> ENotes</a>
    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav mr-auto">
            <li class="nav-item active">
                <a class="nav-link" href="home.jsp"><i class="fa-solid fa-house"></i> Home <span class="sr-only">(current)</span></a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="addNotes.jsp"><i class="fa-solid fa-circle-plus"></i> Add Notes</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="ShowNotes.jsp"><i class="fa-solid fa-address-book"></i> Show Notes</a>
            </li>
        </ul>
        <%
            UserDetails user = (UserDetails) session.getAttribute("userD");
            if (user != null) {%>
        <a href="" class="btn btn-light my-2 my-sm-0 mr-2" data-toggle="modal" data-target="#exampleModal" type="submit"> <i class="fa-solid fa-circle-user" style="font-size:20px;"></i> <%= user.getName()%></a>
        <a href="LogoutServlet" class="btn btn-light my-2 my-sm-0" type="submit"> <i class="fa-solid fa-user-plus"></i> Logout</a>
        <!-- Modal -->
        <div class="modal fade" id="exampleModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="container text-center">
                            <i class="fa fa-user fa-3x"></i>
                            <h5> </h5>
                            <table class="table">
                                <tbody>
                                    <tr>
                                        <th>User Id</th>
                                        <td><%=user.getId()%></td>
                                    </tr>

                                    <tr>
                                        <th>User Name</th>
                                        <td><%=user.getName()%></td>
                                    </tr>

                                    <tr>
                                        <th>Email</th>
                                        <td><%=user.getEmail()%></td>
                                    </tr>

                                    <tr>
                                        <th>Password</th>
                                        <td><%=user.getPassword()%></td>
                                    </tr>
                                </tbody>
                            </table>

                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <button type="button" class="btn btn-primary">Save changes</button>
                    </div>

                </div>
            </div>
        </div>

        <%} else {%>
        <a href="login.jsp" class="btn btn-light my-2 my-sm-0 mr-2" type="submit"> <i class="fa-solid fa-circle-user" style="font-size:20px;"></i> Login</a>
        <a href="register.jsp" class="btn btn-light my-2 my-sm-0" type="submit"> <i class="fa-solid fa-user-plus"></i> Register</a>

        <%}
        %>


    </div>



</nav>