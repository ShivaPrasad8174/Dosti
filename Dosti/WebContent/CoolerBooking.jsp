<%@page import="java.util.ArrayList"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.io.PrintWriter"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>


</head>
<body>
<div  align="center">
		<%
			
			String s1=request.getParameter("s1");
			String temp=request.getParameter("q1");
			int q1=Integer.parseInt(temp);
			
			String s2=request.getParameter("s2");
			String temp1=request.getParameter("q2");
			int q2=Integer.parseInt(temp1);
			
			String s3=request.getParameter("s3");
			String temp2=request.getParameter("q3");
			int q3=Integer.parseInt(temp2);
			
			String s4=request.getParameter("s4");
			String temp3=request.getParameter("q4");
			int q4=Integer.parseInt(temp3);
			
			String s5=request.getParameter("s5");
			String temp4=request.getParameter("q5");
			int q5=Integer.parseInt(temp4);
			
			String s6=request.getParameter("s6");
			String temp5=request.getParameter("q6");
			int q6=Integer.parseInt(temp5);
			
			String s7=request.getParameter("s7");
			String temp6=request.getParameter("q7");
			int q7=Integer.parseInt(temp6);
			PrintWriter pw=response.getWriter();
			ArrayList arr=new ArrayList();
			arr.add(s1);
			arr.add(s2);
			arr.add(s3);
			arr.add(s4);
			arr.add(s5);
			arr.add(s6);
			arr.add(s7);
			ArrayList arr1=new ArrayList();
			arr1.add(q1);
			arr1.add(q2);
			arr1.add(q3);
			arr1.add(q4);
			arr1.add(q5);
			arr1.add(q6);
			arr1.add(q7);
			int bill=0;
			int count=0;
			for(int i=0;i<arr.size();i++)
			{
			String url = "jdbc:mysql://localhost:3306?user=root&password=12345";
			String query="SELECT * FROM dosti.tea_time where Type=?";
			
			Class.forName("com.mysql.jdbc.Driver");
			Connection connection=DriverManager.getConnection(url);
			PreparedStatement ps=connection.prepareStatement(query);
			ps.setString(1, arr.get(i).toString());
			ResultSet rs=ps.executeQuery();
			if(rs.next())
			{
				
				
		%>
		<h1 style="height:'120px';width='500px';color:red;"><%=rs.getString("Type") %>
		<br>
		<%    int price= rs.getInt("price");
			String s=arr1.get(i).toString();
			int no=Integer.parseInt(s);
			
			bill=bill+(price*no);
			
		%>
		<%=no+" * "+ price%>
		<br>
		
		<!--  <%= "bill =  " +bill %> -->  
		
		
		</h1>
		<% 
			
			}
			else{
				count++;
			}
		 
			if(count==7)
			{
		%>
		<h1><%= "no record found" %></h1>
		<% 
			
			}
			
			}
		
		%>
		<h1 style="height:'120px';width='500px';color:red;">
		<%= "bill = "+bill%>	
		</h1>
		
		</div>
</body>
</html>