<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pet World</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%@ include file="header.jsp" %>
	<h2 >Dashboard</h2>

<div class="flex">
<a href="pets.jsp">View Pets</a>
<%
if("admin".equals(session.getAttribute("role"))){
%>
<a href="admin.jsp">Admin</a>
<%
}
%>
</div>
<div class="flex">
<form action="logout.jsp" method="post">
<button type="submit">Logout</button>
</form>
</div>
<img src="entry.jpeg"></img>
	<%@ include file="footer.jsp" %>
</body>
</html>