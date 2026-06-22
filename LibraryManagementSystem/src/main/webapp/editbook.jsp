<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Book</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f4f4f4;
}

.container{
    width:50%;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#2196F3;
    margin-bottom:20px;
}

form{
    display:flex;
    flex-direction:column;
}

label{
    margin-top:10px;
    font-weight:bold;
}

input{
    padding:10px;
    margin-top:5px;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    margin-top:20px;
    padding:10px;
    background:#2196F3;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

button:hover{
    background:#1976D2;
}

.back{
    text-align:center;
    margin-top:20px;
}

.back a{
    text-decoration:none;
    color:#2196F3;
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

<div class="container">


<h2>Edit Book</h2>

<% if(request.getAttribute("status") != null){ %>
    <h3 style="text-align:center;color:green;">
        <%=request.getAttribute("status")%>
    </h3>
<% } %>

<form action="edit">

    <input type="hidden"
           name="id"
           value="<%=request.getParameter("id")%>">

    <label>Book Name</label>
    <input type="text"
           name="bookName"
           value="<%=request.getParameter("bookName")%>"
           required>

    <label>Author</label>
    <input type="text"
           name="author"
           value="<%=request.getParameter("author")%>"
           required>

    <label>ISBN</label>
    <input type="text"
           name="isbn"
           value="<%=request.getParameter("isbn")%>"
           required>

    <label>Category</label>
    <input type="text"
           name="category"
           value="<%=request.getParameter("category")%>"
           required>

    <label>Quantity</label>
    <input type="number"
           name="quantity"
           value="<%=request.getParameter("quantity")%>"
           required>

    <label>Publisher</label>
    <input type="text"
           name="publisher"
           value="<%=request.getParameter("publisher")%>"
           required>

    <label>Shelf No</label>
    <input type="text"
           name="shelfNo"
           value="<%=request.getParameter("shelfNo")%>"
           required>

    <button type="submit">
        Update Book
    </button>

</form>

<div class="back">
    <a href="findAllBooks">Back to Books</a>
</div>

</div>

</body>
</html>
