<html>
<body bgcolor="beige" text="brown">
<center><h1>
<%@page import="java.sql.*"%>
<%
	String s1=request.getParameter("t1");
	//out.println(s1);
try
{
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
Statement st=con.createStatement();
String qry="update staff set status='Deactive' where staffid='"+s1+"'";
	st.executeUpdate(qry);
out.println(s1+" Deleted successfully");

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