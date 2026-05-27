<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Approval</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<%@ include file="db.jsp" %>
<%@ include file="header.jsp" %>

<%
if(!"admin".equals(session.getAttribute("role"))){
    response.sendRedirect("login.jsp");
}
%>

<h2>Manage Adoption Requests</h2>

<table>
<tr>
<th>Request ID</th>
<th>User Name</th>
<th>User Email</th>
<th>Pet Name</th>
<th>Breed</th>
<th>Age</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
Statement st = conn.createStatement();

ResultSet rs = st.executeQuery(
"SELECT adoption.id, adoption.status, adoption.pet_id, " +
"users.name AS user_name, users.email, " +
"pets.name AS pet_name, pets.breed, pets.age, pets.image " +
"FROM adoption " +
"JOIN users ON adoption.user_id = users.id " +
"JOIN pets ON adoption.pet_id = pets.id"
);

while(rs.next()){
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("user_name")%></td>
<td><%=rs.getString("email")%></td>



<td><%=rs.getString("pet_name")%></td>
<td><%=rs.getString("breed")%></td>
<td><%=rs.getInt("age")%></td>
<td><%=rs.getString("status")%></td>

<td>
<a class="table-btn" href="admin_adoption.jsp?approve=<%=rs.getInt("id")%>&pet=<%=rs.getInt("pet_id")%>">Approve</a>

<a class="table-btn reject" href="admin_adoption.jsp?reject=<%=rs.getInt("id")%>">Reject</a>
</td>
</tr>

<%
}
%>

</table>

<%
if(request.getParameter("approve") != null){

int id = Integer.parseInt(request.getParameter("approve"));
int petId = Integer.parseInt(request.getParameter("pet"));

PreparedStatement ps = conn.prepareStatement(
"UPDATE adoption SET status='Approved' WHERE id=?");
ps.setInt(1,id);
ps.executeUpdate();

PreparedStatement ps2 = conn.prepareStatement(
"UPDATE pets SET status='Adopted' WHERE id=?");
ps2.setInt(1,petId);
ps2.executeUpdate();

response.sendRedirect("admin_adoption.jsp");
}

if(request.getParameter("reject") != null){

int id = Integer.parseInt(request.getParameter("reject"));

PreparedStatement ps = conn.prepareStatement(
"UPDATE adoption SET status='Rejected' WHERE id=?");
ps.setInt(1,id);
ps.executeUpdate();

response.sendRedirect("admin_adoption.jsp");
}
%>

<br>

<div style="text-align:center;">
<form action="logout.jsp">
<button>Logout</button>
</form>
</div>
<br><br>
<%@ include file="footer.jsp" %>
</body>
</html>