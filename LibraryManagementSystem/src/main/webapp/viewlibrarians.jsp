<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Librarians</title>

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
    width:90%;
    margin:auto;
    margin-top:40px;
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#1565C0;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th,td{
    border:1px solid #ddd;
    padding:12px;
    text-align:center;
}

th{
    background:#2196F3;
    color:white;
}

tr:nth-child(even){
    background:#f9f9f9;
}

.delete{
    background:red;
    color:white;
    text-decoration:none;
    padding:6px 12px;
    border-radius:5px;
}

.delete:hover{
    background:darkred;
}

.back{
    display:inline-block;
    margin-bottom:20px;
    background:#2196F3;
    color:white;
    text-decoration:none;
    padding:10px 15px;
    border-radius:5px;
}

.back:hover{
    background:#0b7dda;
}

</style>

</head>
<body>

<div class="container">

    <a href="admin.jsp" class="back">Back to Admin Dashboard</a>

    <h2>Registered Librarians</h2>

    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Mobile</th>
            <th>Delete</th>
        </tr>

        <c:forEach items="${librarianList}" var="lib">

            <tr>

                <td>${lib.id}</td>
                <td>${lib.name}</td>
                <td>${lib.email}</td>
                <td>${lib.mobile}</td>

                <td>
                    <a class="delete"
                       href="deleteLibrarian?id=${lib.id}">
                        Delete
                    </a>
                </td>

            </tr>

        </c:forEach>

    </table>

</div>

</body>
</html>