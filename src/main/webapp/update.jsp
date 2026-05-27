<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%@ include file="db.jsp" %>
<%@ include file="header.jsp" %>

<%
String msg="";

/* GET DATA TO EDIT */
int id = Integer.parseInt(request.getParameter("id"));

PreparedStatement ps = conn.prepareStatement(
"SELECT * FROM pets WHERE id=?");

ps.setInt(1,id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<div class="box">

<h3>Update Pet</h3>

<form method="post">

<input type="hidden" name="id" value="<%=id%>">

Name:
<input name="name" value="<%=rs.getString("name")%>"><br>

Breed:
<input name="breed" value="<%=rs.getString("breed")%>"><br>

Age:
<input name="age" value="<%=rs.getInt("age")%>"><br>

<div style="text-align:center;">
<button name="update">Update</button>
</div>

</form>
</div>
<%
/* UPDATE LOGIC */
if(request.getParameter("update")!=null){

int uid = Integer.parseInt(request.getParameter("id"));
String name = request.getParameter("name");
String breed = request.getParameter("breed");
int age = Integer.parseInt(request.getParameter("age"));

PreparedStatement ps2 = conn.prepareStatement(
"UPDATE pets SET name=?, breed=?, age=? WHERE id=?");

ps2.setString(1,name);
ps2.setString(2,breed);
ps2.setInt(3,age);
ps2.setInt(4,uid);

int i=ps2.executeUpdate();
if(i>0){
out.println("<h2 style='text-align:center;'>Updated Successfully!</h2>");
}
}
%>

<%@ include file="footer.jsp" %>
</body>
</html>