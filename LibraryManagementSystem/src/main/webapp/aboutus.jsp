<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System</title>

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
    background:rgba(0,0,0,0.5);
}

.welcome-bar h2{
    font-size:28px;
}

nav{
    position:fixed;
    top:70px;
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
    transition:0.3s;
}

nav a:hover{
    color:#FFD700;
    text-decoration:underline;
}

.container{
    max-width:800px;
    margin:50px auto;
    background:rgba(255,255,255,0.90);
    padding:40px;
    border-radius:20px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

.container h2{
    text-align:center;
    color:#1565C0;
    margin-bottom:20px;
}

.container p{
    font-size:18px;
    line-height:1.8;
    color:#333;
    text-align:justify;
}

.features{
    margin-top:30px;
}

.features h3{
    color:#2E7D32;
    margin-bottom:15px;
}

.features ul{
    padding-left:25px;
}

.features li{
    margin-bottom:12px;
    font-size:17px;
    color:#444;
}

.footer{
    margin-top:50px;
    text-align:center;
    color:white;
    padding:20px;
    background:rgba(0,0,0,0.6);
}

.footer p{
    margin:5px;
}
</style>
</head>

<body>

    <div class="welcome-bar">
        <h2>WELCOME TO LIBRARY MANAGEMENT SYSTEM</h2>
    </div>

    <nav>
        <a href="index.jsp">Home</a>
        <a href="register.jsp">Book Registration</a>
        <a href="login.jsp">Login</a>
        <a href="aboutus.jsp">About Us</a>
        <a href="contactus.jsp">Contact Us</a>
    </nav>

    <div class="container">

        <h2>Library Management System</h2>

        <p>
            The Library Management System is a web-based application designed
            to automate and simplify library operations. It provides an
            efficient way to manage books, maintain records, organize library
            resources, and support librarians in handling daily activities.
            The system enables quick access to book information, simplifies
            book tracking, and ensures secure data management through a
            centralized database.
        </p>

        <div class="features">

            <h3>Key Features</h3>

            <ul>
                <li>Book Registration and Catalog Management</li>
                <li>Secure Login Authentication</li>
                <li>Book Search by ISBN or Title</li>
                <li>View All Books Information</li>
                <li>Update Book Details</li>
                <li>Delete Book Records</li>
                <li>Manage Book Categories</li>
                <li>Track Book Quantity and Availability</li>
                <li>Publisher and Shelf Management</li>
                <li>Secure Database Management</li>
            </ul>

        </div>

    </div>

    <div class="footer">
        <p>© 2026 Library Management System</p>
        <p>All Rights Reserved</p>
    </div>

</body>
</html>