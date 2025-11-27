package TeaTime.Cooler;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/Dostii")
public class Dostii extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		String s1=req.getParameter("s1");
		String temp=req.getParameter("q1");
		int q1=Integer.parseInt(temp);
		PrintWriter pw=resp.getWriter();
		
		String url = "jdbc:mysql://localhost:3306?user=root&password=12345";
		String query="SELECT * FROM dosti.tea_time where Type=?";
		
		try {
			Class.forName("com.mysql.jdbc.Driver");
			Connection conn=DriverManager.getConnection(url);
			PreparedStatement ps=conn.prepareStatement(query);
			ps.setString(1, s1);
			ResultSet rs=ps.executeQuery();
			if (rs.next())
			{
				pw.println(rs.getString("Type"));
				int price=rs.getInt("price");
				pw.println("quantity : "+q1);
				
				pw.println("bill : "+(q1*price));
				
			}
			else
			{
				pw.println("record not found");
			}
			conn.close();
		} 
		catch (Exception e) {
	
			e.printStackTrace();
		}
		
	}
}
