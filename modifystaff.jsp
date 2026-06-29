<html>
<body bgcolor="beige" text="brown">
<form action='modifystaff1.jsp'>
<%@page import="java.sql.*"%>
<center><h1>STAFF UPDATE FORM
<br>
Select Staff Id<select name="t1">
		<option>---SELECT----</option>
<%
	try
	{
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
Statement st=con.createStatement();
String qry="select staffid from staff where status='Active'";
ResultSet rs=st.executeQuery(qry);	
	while(rs.next())
	{
	out.println("<option>"+rs.getString(1)+"</option>");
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
</select>
<input type="submit" value="SHOW">
</form>
</body>
</html> 
