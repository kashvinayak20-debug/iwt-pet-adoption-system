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
	<%@ include file="db.jsp" %>
<%@ include file="header.jsp" %>

<%
if(!"user".equals(session.getAttribute("role"))){
    response.sendRedirect("login.jsp");
}
%>

<h2>Available Pets</h2>

<div class="pet-container">

<%
Statement st = conn.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM pets");

if(!rs.next()){
%>

<h2 style="color:red;">Pets Not Available</h2>

<%
}else{
rs = st.executeQuery("SELECT * FROM pets");

while(rs.next()){
int petId = rs.getInt("id");
%>

<div class="card">

<img src="images/<%=rs.getString("image")%>">

<h3><%=rs.getString("name")%></h3>
<p><b>Breed:</b> <%=rs.getString("breed")%></p>
<p><b>Age:</b> <%=rs.getInt("age")%> years</p>

<%
PreparedStatement ps = conn.prepareStatement(
"SELECT * FROM adoption WHERE user_id=? AND pet_id=?");

ps.setInt(1,(int)session.getAttribute("user_id"));
ps.setInt(2,petId);

ResultSet r2 = ps.executeQuery();

if(r2.next()){
%>

<p><b>Status:</b> <%=r2.getString("status")%></p>

<%
}else{

if("Adopted".equals(rs.getString("status"))){
%>

<p style="color:red;"><b>Sold Out</b></p>

<%
}else{
%>

<form action="adopt.jsp" method="post">
<input type="hidden" name="pet_id" value="<%=petId%>">
<button>Adopt</button>
</form>

<%
}
}
%>

</div>

<%
}
}
%>

</div>

<%@ include file="footer.jsp" %>

</body>
</html>