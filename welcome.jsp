<html>
<body bgcolor="beige" text="brown">
<center><h2>
<%@page import="java.sql.*"%>
<%
int c=0;
try
{
 Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
PreparedStatement pst=con.prepareStatement("select count(*) from staff where status='Active'");
ResultSet rs=pst.executeQuery();
if(rs.next())
{
c=rs.getInt(1);
}
else{
c=0;
}
rs.close();
pst.close();
con.close();
}
catch(Exception e)
{
out.println(e);
}
%>
<a href='bookReserveTables.jsp'>BOOK TABLE</a><br>
<a href='bookingHistory.jsp'>VIEW BOOKING HISTORY(<%= c %>)</a><br>
<a href='cancelBooking.jsp'> CANCEL BOOKING </a><br>


</body>
</html>
