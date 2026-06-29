<%@ page import="java.sql.*" %>
<html>
<head>
<title>Book Table</title>
</head>

<body bgcolor="beige" text="brown">

<center>
<h1>RESTAURANT TABLE BOOKING</h1>
<h2>TABLE BOOKING</h2>
<hr width="80%">

<%
String bookingId = request.getParameter("bookingId");

if(bookingId != null)
{
    String customer = request.getParameter("custName");
    String restaurant = request.getParameter("restaurant");
    String date = request.getParameter("bookDate");
    String time = request.getParameter("bookTime");
    String persons = request.getParameter("persons");
    String tableType = request.getParameter("tableType");

    try
    {
        Class.forName("com.mysql.jdbc.Driver");

        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb","root","Shriyadade05");

        PreparedStatement ps = con.prepareStatement("insert into restaurant_bookings values(?,?,?,?,?,?,?)");

        ps.setString(1, bookingId);
        ps.setString(2, customer);
        ps.setString(3, restaurant);
        ps.setString(4, date);
        ps.setString(5, time);
        ps.setInt(6, Integer.parseInt(persons));
        ps.setString(7, tableType);

        int x = ps.executeUpdate();

        if(x > 0)
        {
            out.println("<font color='green'><b>Table Booked Successfully!</b></font>");
        }

        con.close();
    }
    catch(Exception e)
    {
        out.println("<font color='red'>" + e.getMessage() + "</font>");
    }
}
%>

<form method="post">

<table border="1" cellpadding="8" cellspacing="0">

<tr>
<td><b>Booking Id</b></td>
<td><input type="text" name="bookingId"></td>
</tr>

<tr>
<td><b>Customer Name</b></td>
<td><input type="text" name="custName"></td>
</tr>

<tr>
<td><b>Restaurant Name</b></td>
<td>
<select name="restaurant">
<option>--SELECT--</option>
<option>Paradise</option>
<option>Barbeque Nation</option>
<option>Dominos</option>
<option>KFC</option>
</select>
</td>
</tr>

<tr>
<td><b>Booking Date</b></td>
<td><input type="date" name="bookDate"></td>
</tr>

<tr>
<td><b>Booking Time</b></td>
<td><input type="time" name="bookTime"></td>
</tr>

<tr>
<td><b>No Of Persons</b></td>
<td><input type="number" name="persons"></td>
</tr>

<tr>
<td colspan="2" align="center">
<input type="submit" value="Book Table">
</td>
</tr>

</table>

</form>

<br>

<a href="welcome.jsp">GO Back</a>

</center>
</body>
</html>