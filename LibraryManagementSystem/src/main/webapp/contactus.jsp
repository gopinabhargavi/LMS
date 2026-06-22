<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System - Contact Us</title>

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
    max-width:700px;
    margin:40px auto;
    background:rgba(255,255,255,0.9);
    padding:40px;
    border-radius:20px;
    box-shadow:0 4px 15px rgba(0,0,0,0.3);
    text-align:center;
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

.contact-info{
    margin-top:25px;
    text-align:left;
}

.contact-info p{
    margin-bottom:15px;
}

.footer{
    text-align:center;
    color:white;
    margin-top:50px;
    padding:20px;
    background:rgba(0,0,0,0.5);
}
</style>

</head>

<body>

<div class="welcome-bar">
    <h3>WELCOME TO LIBRARY MANAGEMENT SYSTEM</h3>
</div>

<nav>
    <a href="index.jsp">Home</a>
    <a href="register.jsp">Book Registration</a>
    <a href="login.jsp">Login</a>
    <a href="aboutus.jsp">About Us</a>
    <a href="contactus.jsp">Contact Us</a>
</nav>

<div class="container">

    <h2>Contact Us</h2>

    <p>
        For book management support, library services, account assistance,
        and general inquiries, please contact us using the details below.
    </p>

    <div class="contact-info">
        <p><strong>Library Name:</strong> Central Library Management System</p>
        <p><strong>Email:</strong> support@library.com</p>
        <p><strong>Phone:</strong> +91 9876543210</p>
        <p><strong>Librarian:</strong> Library Administrator</p>
        <p><strong>Address:</strong> MG Road, Vijayawada, Andhra Pradesh, India</p>
        <p><strong>Office Hours:</strong> Monday - Saturday, 9:00 AM - 6:00 PM</p>
    </div>

</div>

<div class="footer">
    © 2026 Library Management System | All Rights Reserved
</div>

</body>
</html>