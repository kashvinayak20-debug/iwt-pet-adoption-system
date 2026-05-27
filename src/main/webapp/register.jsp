<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%@ include file="header.jsp" %>
	<%@ include file="db.jsp" %>

<div class="box">
<h3>Register</h3>
<form method="post">
Name: <input  type="text" name="name" placeholder="Name"><br><br>
Email: <input  type="email" name="email" placeholder="Email"><br><br>
Password: <input type="password" name="pass" placeholder="Password"><br><br>
<button>Register</button>
</form>
</div>
<%
if(request.getMethod().equals("POST")){
PreparedStatement ps = conn.prepareStatement(
"INSERT INTO users(name,email,password) VALUES(?,?,?)");

ps.setString(1, request.getParameter("name"));
ps.setString(2, request.getParameter("email"));
ps.setString(3, request.getParameter("pass"));

ps.executeUpdate();
out.println("<h2 style='text-align:center;'>Registered!</h2>");
}
%>
<img src="register.png"></img>
<%@ include file="footer.jsp" %>
</body>
</html>