<html>
<body bgcolor="beige" text="brown">
<%@page import="java.sql.*"%>
<center><h1>
<table border="1" width="700">
<tr>
	<th> staff Id</th>
	<th> staff Name</th>
	<th> Phone No</th>
	<th> Email</th>
	<th> Photo</th>
	<th> Gender</th>
	<th> Joining Date</th>	
</tr>
<%
try
{
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select *from staff where status='Active'");

	while(rs.next())
	{
	String staffid=rs.getString(1);
	String x=rs.getString(5);
	//out.println(x);
//out.println(application.getRealPath(x));
out.println("<tr><td>"+staffid+"</td>");
out.println("<td>"+rs.getString(2)+"</td>");
out.println("<td>"+rs.getString(3)+"</td>");
out.println("<td>"+rs.getString(4)+"</td>");
out.println("<td><img src='"+x+"' width='100' height='100'></td>");
out.println("<td>"+rs.getString(6)+"</td>");
out.println("<td>"+rs.getString(8)+"</td>");
out.println("<td><a href='deletestaff1.jsp?t1="+staffid+"'>delete</a></td>");
out.println("</tr>");
	
}
	rs.close();
	st.close();
	con.close();
}
catch(Exception e)
{
	out.println(e);
}
%>
</body>
</html>
