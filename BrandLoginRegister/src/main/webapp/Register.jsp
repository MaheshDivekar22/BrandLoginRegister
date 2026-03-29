<%@page import="java.sql.*"%>
    
    <% 
    
    String u = request.getParameter("uname");
    String p = request.getParameter("pass");
    String em = request.getParameter("email");
    String g = request.getParameter("gender");

    try{
    	
    	Class.forName("oracle.jdbc.driver.OracleDriver");
    	Connection c = DriverManager.getConnection
    	("jdbc:oracle:thin:@localhost:1521:xe","system","root");
    	
    	String sql = "insert into Company values(?,?,?,?)";
    	PreparedStatement ps = c.prepareStatement(sql);

    	ps.setString(1,u);
    	ps.setString(2,p);
    	ps.setString(3,em);
    	ps.setString(4,g);
    	
    	int a = ps.executeUpdate();
    	
    	if(a > 0)
    	{
    		out.println("Account created successfully..");
    		
    		out.print("<a href='login.html'>Now Login</a>");
    		// response.sendRedirect("welcome.html");
    	}
    	else
    	{
    		out.print("Something Wrong..");
    		//response.sendRedirect("error.html");
    	}
    	
    }
    catch(Exception e){
    	out.println(e);
    }
    
    
    
    %>