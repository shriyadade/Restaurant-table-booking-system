<html>
<body bgcolor="beige" text="brown">
<center><h2> STAFF Details
<%@page import = "java.sql.*"%>
<table border="1" width="100%">
<tr>
<th>Staff ID</th>
<th>Staff Name</th>
<th>Contact number</th>
<th>Email</th>
<th>Date of Birth</th>
<th>Photo</th>
<th>Joining Date</th>
</tr>
<%
try
{
 Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
PreparedStatement pst=con.prepareStatement("select * from staff where status='Active'");
ResultSet rs=pst.executeQuery();
while(rs.next())
{
out.println("<tr>");
out.println("<th>"+rs.getString(1)+"</th>");
out.println("<th>"+rs.getString(2)+"</th>");
out.println("<th>"+rs.getString(3)+"</th>");
out.println("<th>"+rs.getString(4)+"</th>");
out.println("<th>"+rs.getString(5)+"</th>");
String x=rs.getString(7);
out.println("<th><a href='zoom.jsp?t1="+x+"'><img src='"+x+"' width=100 height=100></a></th>");
out.println("<th>"+rs.getString(8)+"</th>");
out.println("</tr>");
}
}
catch(Exception e)
{
out.println(e);
}
%>



