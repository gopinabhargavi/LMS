<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Book</title>

<style>
body{
    font-family:Arial,sans-serif;
    background:#f4f4f4;
}

.container{
    width:70%;
    margin:auto;
    margin-top:50px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

h2{
    text-align:center;
    color:#2196F3;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th,td{
    border:1px solid #ddd;
    padding:12px;
}

th{
    background:#2196F3;
    color:white;
    width:30%;
}
</style>

</head>
<body>

<div class="container">

    <h2>Book Details</h2>

    <table>

        <tr>
            <th>Book ID</th>
            <td>${book.id}</td>
        </tr>

        <tr>
            <th>Book Name</th>
            <td>${book.bookName}</td>
        </tr>

        <tr>
            <th>Author</th>
            <td>${book.author}</td>
        </tr>

        <tr>
            <th>ISBN</th>
            <td>${book.isbn}</td>
        </tr>

        <tr>
            <th>Category</th>
            <td>${book.category}</td>
        </tr>

        <tr>
            <th>Quantity</th>
            <td>${book.quantity}</td>
        </tr>

        <tr>
            <th>Publisher</th>
            <td>${book.publisher}</td>
        </tr>

        <tr>
            <th>Shelf Number</th>
            <td>${book.shelfNo}</td>
        </tr>

    </table>

</div>

</body>
</html>