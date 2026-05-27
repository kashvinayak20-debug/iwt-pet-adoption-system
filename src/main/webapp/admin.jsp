<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>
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

<h2>Add Pet</h2>

<div class="box">
<form method="post" onsubmit="return validateForm()">

Pet Name: <input name="name" id="name" placeholder="Pet Name"><br>
Breed: <input name="breed" id="breed" placeholder="Breed"><br>
Age: <input name="age" id="age" placeholder="Age"><br>

<select name="image" id="image">
<option value="">Select Image</option>
<option>beagle.webp</option>
<option>germanshepherd.jfif</option>
<option>goldenretriever.webp</option>
<option>persian.webp</option>
<option>poodles.webp</option>
<option>ragdoll.webp</option>
<option>siamese.webp</option>
</select><br>

<div class="form-center">
<button name="add">Add Pet</button>
</div>

</form>
</div>

<script>
function validateForm(){
    let name=document.getElementById("name").value;
    let breed=document.getElementById("breed").value;
    let age=document.getElementById("age").value;
    let image=document.getElementById("image").value;

    if(name=="" || breed=="" || age=="" || image==""){
        alert("All fields are required!");
        return false;
    }
    return true;
}
</script>

<%
if(request.getParameter("add")!=null){
PreparedStatement ps = conn.prepareStatement(
"INSERT INTO pets(name,breed,age,image,status) VALUES(?,?,?,?,?)");

ps.setString(1,request.getParameter("name"));
ps.setString(2,request.getParameter("breed"));
ps.setInt(3,Integer.parseInt(request.getParameter("age")));
ps.setString(4,request.getParameter("image"));
ps.setString(5,"Available");

ps.executeUpdate();
response.sendRedirect("admin.jsp");
}
%>

<h2>Manage Pets</h2>

<div class="pet-container">

<%
Statement st = conn.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM pets");

if(!rs.next()){
%>

<h2 style="color:red;">No Pets Added</h2>

<%
}else{
rs = st.executeQuery("SELECT * FROM pets");

while(rs.next()){
%>

<div class="card">

<img src="images/<%=rs.getString("image")%>">

<h3><%=rs.getString("name")%></h3>
<p><b>Breed:</b> <%=rs.getString("breed")%></p>
<p><b>Age:</b> <%=rs.getInt("age")%> years</p>
<p><b>Status:</b> <%=rs.getString("status")%></p>

<div class="flex">
<a href="update.jsp?id=<%=rs.getInt("id")%>">Update</a>
<a href="admin.jsp?delete=<%=rs.getInt("id")%>">Delete</a>
</div>

</div>

<%
}
}
%>

</div>

<%
if(request.getParameter("delete")!=null){
int id = Integer.parseInt(request.getParameter("delete"));

PreparedStatement ps = conn.prepareStatement(
"DELETE FROM pets WHERE id=?");

ps.setInt(1,id);
ps.executeUpdate();

response.sendRedirect("admin.jsp");
}
%>

<br>

<div style="text-align:center; margin:20px;">
<a href="admin_adoption.jsp">Manage Adoption Requests</a>

<br><br>

<form action="logout.jsp">
<button>Logout</button>
</form>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>