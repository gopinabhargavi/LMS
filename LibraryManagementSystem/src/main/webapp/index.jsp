<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System - Home</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    min-height:100vh;
    padding-top:150px;
    transition:background-image 0.5s ease;
}

.welcome-bar{
    position:fixed;
    top:0;
    width:100%;
    text-align:center;
    padding:15px 0;
    font-size:24px;
    font-weight:bold;
    color:white;
    z-index:1000;
}

nav{
    position:fixed;
    top:55px;
    width:100%;
    display:flex;
    justify-content:center;
    gap:30px;
    padding:15px 0;
    z-index:999;
}

nav a{
    color:white;
    text-decoration:none;
    font-weight:bold;
    font-size:18px;
}

nav a:hover{
    text-decoration:underline;
    color:bisque;
}

.container{
    max-width:700px;
    margin:30px auto;
    background:rgba(255,255,255,0.85);
    padding:30px;
    border-radius:25px;
    border:2px solid #444;
    display:none;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
}

.container h2{
    text-align:center;
    color:#1565C0;
    margin-bottom:20px;
}

.container p{
    text-align:center;
    font-size:18px;
    line-height:1.8;
    color:#333;
}

.features{
    margin-top:25px;
}

.features h3{
    color:#2E7D32;
    margin-bottom:15px;
}

.features ul{
    padding-left:25px;
}

.features li{
    margin-bottom:10px;
    font-size:17px;
    color:#333;
}

.footer{
    text-align:center;
    color:white;
    margin-top:40px;
    padding:20px;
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
    <a href="aboutus.jsp">About Us</a>
    <a href="contactus.jsp">Contact Us</a>
</nav>

<div id="home" class="container">

    <h2>Welcome to the Library Management System</h2>

    <p>
        The Library Management System is a web-based application
        designed to manage books, library records, and inventory
        efficiently. The system provides secure access for
        administrators and librarians to maintain and monitor
        library operations.
    </p>

    <div class="features">

        <h3>Key Features</h3>

        <ul>
            <li>Admin Login Authentication</li>
            <li>Librarian Login Authentication</li>
            <li>View All Books</li>
            <li>Search Books by ISBN</li>
            <li>Book Availability Tracking</li>
            <li>Library Inventory Management</li>
            <li>Book Category Management</li>
            <li>Secure Database Management</li>
            <li>Role-Based Access Control</li>
            <li>Book Record Maintenance</li>
        </ul>

    </div>

</div>

<div id="registration" class="container"></div>
<div id="login" class="container"></div>
<div id="admin" class="container"></div>
<div id="about" class="container"></div>
<div id="contact" class="container"></div>

<div class="footer">
    © 2026 Library Management System | All Rights Reserved
</div>

<script>

function showSection(sectionId){

    const sections=[
        'home',
        'registration',
        'login',
        'admin',
        'about',
        'contact'
    ];

    const backgrounds={
        home:'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        registration:'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        login:'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        admin:'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        about:'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        contact:'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)'
    };

    sections.forEach(id=>{
        document.getElementById(id).style.display =
        (id===sectionId)?'block':'none';
    });

    document.body.style.backgroundImage =
    backgrounds[sectionId] || '';
}

showSection('home');

</script>

</body>
</html>