<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Library Management System - Login</title>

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
    max-width:500px;
    margin:30px auto;
    background:rgba(255,255,255,0.8);
    padding:30px;
    border-radius:25px;
    border:2px solid #444;
    display:none;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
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
    background-color:#2196F3;
    color:white;
    border:none;
    border-radius:25px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background-color:#0b7dda;
}

h1,h2,h3{
    text-align:center;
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

    <form action="login">

        <h1>Library Login</h1>

        

        <% if(request.getAttribute("status") != null){ %>
            <h2><%=request.getAttribute("status")%></h2>
        <% } %>

        <label>Email</label>
        <input type="email" name="email" required />

        <label>Password</label>
        <input type="password" name="password" required />

        <button type="submit">Login</button>

    </form>

</div>

<div id="registration" class="container"></div>
<div id="login" class="container"></div>
<div id="admin" class="container"></div>
<div id="about" class="container"></div>
<div id="contact" class="container"></div>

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

    sections.forEach(id=>{
        document.getElementById(id).style.display=
        (id===sectionId)?'block':'none';
    });

    document.body.style.backgroundImage=
    'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)';
}

showSection('home');

</script>

</body>
</html>