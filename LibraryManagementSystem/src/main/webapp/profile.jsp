<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Librarian Profile</title>
</head>
<body>

<h2>Librarian Profile</h2>

<p>
    Logged in as:
    <b><%=session.getAttribute("email")%></b>
</p>

<a href="librarian.jsp">Back</a>

</body>
</html>