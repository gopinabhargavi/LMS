<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Library Management System</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    min-height: 100vh;
    padding-top: 150px;
    transition: background-image 0.5s ease;
}

.welcome-bar {
    position: fixed;
    top: 0;
    width: 100%;
    text-align: center;
    padding: 15px 0;
    font-size: 24px;
    font-weight: bold;
    color: whitesmoke;
    z-index: 1000;
}

.welcome-bar:hover {
    color: beige;
}

nav {
    position: fixed;
    top: 55px;
    width: 100%;
    display: flex;
    justify-content: center;
    gap: 30px;
    padding: 15px 0;
    z-index: 999;
    background-color: transparent;
}

nav a {
    color: white;
    text-decoration: none;
    font-weight: bold;
    font-size: 18px;
    cursor: pointer;
}

nav a:hover {
    text-decoration: underline;
    color: bisque;
}

.container,
.section-content,
.home-content {
    max-width: 600px;
    margin: 30px auto;
    background: rgba(255, 255, 255, 0.7);
    padding: 30px;
    border-radius: 25px;
    border: 2px solid #444;
    display: none;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
}

form {
    display: flex;
    flex-direction: column;
}

label {
    margin-top: 12px;
    font-weight: bold;
}

input,
textarea {
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #aaa;
    border-radius: 5px;
}

button {
    margin-top: 20px;
    padding: 12px;
    background-color: #2196F3;
    color: white;
    border: none;
    border-radius: 25px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background-color: #0b7dda;
}

h1, h2, h3 {
    text-align: center;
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

<div id="home" class="container">

    <h2>Welcome, <%=session.getAttribute("email")%></h2>

    <form action="edit">

        <h1>Edit Book Details</h1>

        <% if(request.getAttribute("status") != null){ %>
            <h3><%=request.getAttribute("status")%></h3>
        <% } %>

        <label for="id">Book ID</label>
        <input type="text" name="id"
               value="<%=request.getParameter("id")%>"
               readonly required />

        <label for="bookName">Book Name</label>
        <input type="text" name="bookName"
               value="<%=request.getParameter("bookName")%>"
               required />

        <label for="author">Author</label>
        <input type="text" name="author"
               value="<%=request.getParameter("author")%>"
               required />

        <label for="isbn">ISBN</label>
        <input type="text" name="isbn"
               value="<%=request.getParameter("isbn")%>"
               required />

        <label for="category">Category</label>
        <input type="text" name="category"
               value="<%=request.getParameter("category")%>"
               required />

        <label for="quantity">Quantity</label>
        <input type="number" name="quantity"
               value="<%=request.getParameter("quantity")%>"
               required />

        <label for="publisher">Publisher</label>
        <input type="text" name="publisher"
               value="<%=request.getParameter("publisher")%>"
               required />

        <label for="shelfNo">Shelf Number</label>
        <input type="text" name="shelfNo"
               value="<%=request.getParameter("shelfNo")%>"
               required />

        <button type="submit">Update Book</button>

    </form>

</div>

<div id="registration" class="container"></div>
<div id="login" class="container"></div>
<div id="admin" class="section-content"></div>
<div id="about" class="section-content"></div>
<div id="contact" class="section-content"></div>

<script>

function showSection(sectionId) {

    const sections = [
        'home',
        'registration',
        'login',
        'admin',
        'about',
        'contact'
    ];

    const backgrounds = {
        home: 'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        registration: 'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        login: 'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        admin: 'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        about: 'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)',
        contact: 'url(https://images.unsplash.com/photo-1521587760476-6c12a4b040da)'
    };

    sections.forEach(id => {
        document.getElementById(id).style.display =
            (id === sectionId) ? 'block' : 'none';
    });

    document.body.style.backgroundImage =
        backgrounds[sectionId] || '';
}

showSection('home');

</script>

</body>
</html>