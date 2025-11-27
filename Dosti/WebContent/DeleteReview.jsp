<%@page import="java.sql.PreparedStatement"%>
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
	<%
		String temp=request.getParameter("phno");
		
		String url = "jdbc:mysql://localhost:3306?user=root&password=12345";
		String query="DELETE FROM dosti.reviews WHERE moblieNo=?";
		
		Class.forName("com.mysql.jdbc.Driver");
		Connection connection=DriverManager.getConnection(url);
		PreparedStatement ps=connection.prepareStatement(query);
		ps.setString(1, temp);
		int num=ps.executeUpdate();
		if(num>0)
		{
	%>
				<%="Successfully deleted your review" %>
	
	<% 
		}
		else
		{
	%>
				<%= "Invaild mobile no" %>
	<%
		}
	%>
</body>
</html>