<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Adopt</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%@ include file="db.jsp" %>
	<%@ include file="header.jsp" %>

<%
int uid=(int)session.getAttribute("user_id");
int pid=Integer.parseInt(request.getParameter("pet_id"));

PreparedStatement ps=conn.prepareStatement(
"INSERT INTO adoption(user_id,pet_id,status) VALUES(?,?,?)");

ps.setInt(1,uid);
ps.setInt(2,pid);
ps.setString(3,"Pending");
ps.executeUpdate();
%>

<script>
alert("Adoption Request Sent!\n\nThis adoption is being notified to Animal Welfare Authority (Govt) for verification.");
window.location="pets.jsp";
</script>
<%@ include file="footer.jsp" %>
</body>
</html>