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
                <a class="nav-link" href="index.jsp"><i class="fa-solid fa-house"></i> Home <span class="sr-only">(current)</span></a>
                
            </li>
            
            <li class="nav-item active">
                <a href="login.jsp" class="nav-link"> <i class="fa-solid fa-circle-user"></i> Login</a>
                
            </li>
            
            <li class="nav-item active">
                <a href="register.jsp" class="nav-link"> <i class="fa-solid fa-user-plus"></i> Register</a>

            </li>
            

        </ul>


    </div>













</nav>