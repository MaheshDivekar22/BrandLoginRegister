<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>


<% 

String u = request.getParameter("uname");
String p = request.getParameter("pass");

try{
	
	Class.forName("oracle.jdbc.driver.OracleDriver");
	Connection c = DriverManager.getConnection
	("jdbc:oracle:thin:@localhost:1521:xe","system","root");
	
	String sql = "select * from Company where uname=? and pass=?";
	PreparedStatement ps = c.prepareStatement(sql);

	ps.setString(1,u );
	ps.setString(2,p);
	
	ResultSet rs = ps.executeQuery();
	
	if(rs.next())
	{
		response.sendRedirect("welcome.html");
	}
	else
	{
		response.sendRedirect("error.html");
	}
	
}
catch(Exception e){
	out.println(e);
}
%>