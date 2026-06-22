<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System - Search Book</title>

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

.welcome-bar h3{
    font-size:28px;
}

nav{
    position:fixed;
    top:65px;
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
    font-size:18px;
    font-weight:bold;
}

nav a:hover{
    color:#FFD700;
    text-decoration:underline;
}

.container{
    max-width:500px;
    margin:50px auto;
    background:rgba(255,255,255,0.9);
    padding:40px;
    border-radius:20px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

.container h2{
    text-align:center;
    color:#1565C0;
    margin-bottom:20px;
}

form{
    display:flex;
    flex-direction:column;
}

label{
    margin-top:15px;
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
    color:red;
    margin-top:10px;
}
</style>

</head>

<body>

<%
    String email = (String)session.getAttribute("email");

    if(email == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="welcome-bar">
    <h3>WELCOME TO LIBRARY MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="findAllBooks">View Books</a>
    <a href="searchbook.jsp">Search Book</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">

    <h2>Search Book</h2>

    <% if(request.getAttribute("status") != null){ %>
        <div class="status">
            <%=request.getAttribute("status") %>
        </div>
    <% } %>

    <form action="findBookByISBN">

        <label>Enter ISBN Number</label>
        <input type="text" name="isbn" required>

        <button type="submit">Search Book</button>

    </form>

</div>

</body>
</html>