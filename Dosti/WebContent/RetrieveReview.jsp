<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<div align="center">
	<%
		String url = "jdbc:mysql://localhost:3306?user=root&password=12345";
		String query="SELECT * FROM dosti.reviews ";
		
		Class.forName("com.mysql.jdbc.Driver");
		Connection connection=DriverManager.getConnection(url);
		Statement statement=connection.createStatement();
		ResultSet rs=statement.executeQuery(query);
		if(rs.last())
			{
			rs.beforeFirst();
			while(rs.next())
			{
			%>
			<%=rs.getString(1) %>
			<br>	
	<% 
			}
			}
			else{
		%>
		<%="no records found" %>
		<% 
			
			}
		connection.close();
		
	%>
	</div>
</body>
</html>