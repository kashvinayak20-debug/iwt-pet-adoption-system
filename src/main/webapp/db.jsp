<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Database Connection</title>
</head>
<body>
	<%
		String driverName="org.postgresql.Driver";
		String url="jdbc:postgresql://localhost:5432/pet_db";
		String username="postgres";
		String password = "YOUR_DB_PASSWORD";
		Connection conn=null;
		try {
			Class.forName(driverName);
			conn=DriverManager.getConnection(url,username,password);
		}
		catch(ClassNotFoundException ob) {
			ob.printStackTrace();
		}
		catch(SQLException ob) {
			ob.printStackTrace();
		}
		%>
</body>
</html>