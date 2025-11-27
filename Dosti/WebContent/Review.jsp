<%@page import="java.io.PrintWriter"%>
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
			String rv=request.getParameter("rv");
			String temp=request.getParameter("no");
			int rating=Integer.parseInt(temp);
			String phno=request.getParameter("ph");
			
			String url = "jdbc:mysql://localhost:3306?user=root&password=12345";
			String query= "insert into dosti.reviews values(?,?,?)";
			
			Class.forName("com.mysql.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps=connection.prepareStatement(query);
			ps.setString(1, rv);
			ps.setInt(2, rating);
			ps.setString(3, phno);
			PrintWriter pw=response.getWriter();
			int num=ps.executeUpdate();
			if(num>0)
			{
		%>
		<%="successfully  inserted" %>	
		<% 
			}
			else{
				
			
		%>
		<%="invaild entry" %>
		<%
			}
		%>
</body>
</html>