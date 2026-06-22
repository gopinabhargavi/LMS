<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System - Admin Dashboard</title>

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
    z-index:1000;
    background:rgba(0,0,0,0.6);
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
    gap:25px;
    padding:15px 0;
    background:rgba(0,0,0,0.6);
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
    max-width:700px;
    margin:50px auto;
    background:rgba(255,255,255,0.92);
    padding:40px;
    border-radius:20px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

.container h2{
    color:#1565C0;
    margin-bottom:20px;
}

.container p{
    font-size:18px;
    line-height:1.8;
    color:#333;
}

.features{
    margin-top:25px;
    text-align:left;
}

.features h3{
    color:#2E7D32;
    margin-bottom:15px;
}

.features ul{
    padding-left:20px;
}

.features li{
    margin-bottom:10px;
    font-size:17px;
}

.footer{
    text-align:center;
    color:white;
    margin-top:50px;
    padding:20px;
    background:rgba(0,0,0,0.6);
}
</style>
</head>

<body>

<%
    String email = (String)session.getAttribute("email");
    String role = (String)session.getAttribute("role");

    if(email == null || !"admin".equals(role)){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="welcome-bar">
    <h3>WELCOME TO LIBRARY MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="admin.jsp">Home</a>
    <a href="register.jsp">Add Book</a>
    <a href="findAllBooks">View Books</a>
    <a href="searchbook.jsp">Search Book</a>
    <a href="librarianregister.jsp">Register Librarian</a>
    <a href="viewLibrarians">View Librarians</a>
    <a href="logout">Logout</a>
</nav>

<div class="container">

    <h2>Welcome Administrator</h2>

    <p>
        Logged in as:
        <strong><%= email %></strong>
    </p>

    <div class="features">

        <h3>Administrator Functions</h3>

        <ul>
            <li>Add New Books</li>
            <li>View All Books</li>
            <li>Search Books by ISBN</li>
            <li>Update Book Information</li>
            <li>Delete Book Records</li>
            <li>Register Librarians</li>
            <li>Manage Library Inventory</li>
            <li>Track Book Availability</li>
            <li>Manage Book Categories</li>
            <li>Maintain Library Database</li>
        </ul>

    </div>

</div>

<div class="footer">
    © 2026 Library Management System | All Rights Reserved
</div>

</body>
</html>