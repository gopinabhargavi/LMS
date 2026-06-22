<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System - Librarian Registration</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background-image:url('https://images.unsplash.com/photo-1521587760476-6c12a4b040da');
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    min-height:100vh;
    padding-top:150px;
}

.welcome-bar{
    position:fixed;
    top:0;
    width:100%;
    text-align:center;
    padding:15px 0;
    color:white;
    background:rgba(0,0,0,0.5);
    z-index:1000;
}

nav{
    position:fixed;
    top:60px;
    width:100%;
    display:flex;
    justify-content:center;
    gap:30px;
    padding:15px 0;
    background:rgba(0,0,0,0.5);
    z-index:999;
}

nav a{
    color:white;
    text-decoration:none;
    font-weight:bold;
    font-size:18px;
}

nav a:hover{
    color:#FFD700;
    text-decoration:underline;
}

.container{
    max-width:500px;
    margin:40px auto;
    background:rgba(255,255,255,0.9);
    padding:40px;
    border-radius:20px;
    box-shadow:0 4px 15px rgba(0,0,0,0.3);
}

h2{
    text-align:center;
    color:#1565C0;
    margin-bottom:20px;
}

form{
    display:flex;
    flex-direction:column;
}

label{
    margin-top:12px;
    font-weight:bold;
}

input{
    padding:10px;
    margin-top:5px;
    border:1px solid #aaa;
    border-radius:5px;
}

button{
    margin-top:20px;
    padding:12px;
    background:#2196F3;
    color:white;
    border:none;
    border-radius:25px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#0b7dda;
}

.status{
    text-align:center;
    color:green;
    margin-bottom:15px;
}
</style>

</head>

<body>

<div class="welcome-bar">
    <h3>WELCOME TO LIBRARY MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="librarianregister.jsp">Register Librarian</a>
    <a href="aboutus.jsp">About Us</a>
    <a href="contactus.jsp">Contact Us</a>
</nav>

<div class="container">

    <h2>Librarian Registration</h2>

    <% if(request.getAttribute("status") != null){ %>
        <div class="status">
            <%=request.getAttribute("status")%>
        </div>
    <% } %>

    <form action="registerLibrarian">

        <label>Name</label>
        <input type="text" name="name" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <label>Mobile Number</label>
        <input type="text" name="mobile"
               pattern="[0-9]{10}" required>

        <button type="submit">
            Register Librarian
        </button>

    </form>

</div>

</body>
</html>