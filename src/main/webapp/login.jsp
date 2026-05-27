<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Log In</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%@ include file="header.jsp" %>
	<%@ include file="db.jsp" %>
<div class="box">
<h3>Login</h3>
<form method="post">
Email: <input type="email" name="email" placeholder="Email"><br><br>
Password: <input type="password" name="pass" placeholder="Password"><br><br>
<button>Login</button>
</form>
</div>

<%
if(request.getMethod().equals("POST")){

String email = request.getParameter("email");
String pass = request.getParameter("pass");

/* ADMIN LOGIN */
if(email.equals("admin@gmail.com") && pass.equals("admin123")){
    session.setAttribute("role","admin");
    response.sendRedirect("admin.jsp");
}
else{

PreparedStatement ps = conn.prepareStatement(
"SELECT * FROM users WHERE email=? AND password=?");

ps.setString(1,email);
ps.setString(2,pass);

ResultSet rs = ps.executeQuery();

if(rs.next()){
    session.setAttribute("user_id",rs.getInt("id"));
    session.setAttribute("role","user");
    response.sendRedirect("entry.jsp");
}else{
    out.println("<h2 style='text-align:center;'>Invalid Login!</h2>");
}
}
}
%>
<img src="login.png"></img>
<%@ include file="footer.jsp" %>
</body>
</html>