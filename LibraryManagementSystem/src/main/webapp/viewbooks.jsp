<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books</title>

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
    width:95%;
    margin:auto;
    margin-top:40px;
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#2196F3;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th,td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}

th{
    background:#2196F3;
    color:white;
}

a{
    text-decoration:none;
    padding:6px 12px;
    color:white;
    border-radius:5px;
}

.edit{
    background:green;
}

.delete{
    background:red;
}

.edit:hover{
    background:darkgreen;
}

.delete:hover{
    background:darkred;
}

</style>

</head>
<body>

<div class="container">

    <h2>Book Details</h2>

    <table>

        <tr>
            <th>ID</th>
            <th>Book Name</th>
            <th>Author</th>
            <th>ISBN</th>
            <th>Category</th>
            <th>Publisher</th>
            <th>Quantity</th>
            <th>Shelf No</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>

        <c:forEach items="${bookList}" var="book">

            <tr>

                <td>${book.id}</td>
                <td>${book.bookName}</td>
                <td>${book.author}</td>
                <td>${book.isbn}</td>
                <td>${book.category}</td>
                <td>${book.publisher}</td>
                <td>${book.quantity}</td>
                <td>${book.shelfNo}</td>

                <td>
                    <a class="edit"
                    href="editbook.jsp?id=${book.id}&bookName=${book.bookName}&author=${book.author}&isbn=${book.isbn}&category=${book.category}&publisher=${book.publisher}&quantity=${book.quantity}&shelfNo=${book.shelfNo}">
                    Edit
                    </a>
                </td>

                <td>
                    <a class="delete"
                    href="deleteBook?id=${book.id}">
                    Delete
                    </a>
                </td>

            </tr>

        </c:forEach>

    </table>

</div>

</body>
</html>