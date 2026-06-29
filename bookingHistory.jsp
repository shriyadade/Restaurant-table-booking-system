<%@ page import="java.sql.*" %>
<html>
<body bgcolor="beige" text="brown">
<center>
    <h1>RESTAURANT TABLE BOOKING</h1>
    <h3>Your Booking History</h3>
    <hr width="80%">
    
    <table border="1" cellpadding="10" cellspacing="0" width="80%">
        <tr bgcolor="brown">
            <th><font color="beige">Booking ID</font></th>
            <th><font color="beige">Customer Name</font></th>
            <th><font color="beige">Restaurant Name</font></th>
            <th><font color="beige">Date</font></th>
            <th><font color="beige">Time Slot</font></th>
            <th><font color="beige">Guests</font></th>
            <th><font color="beige">Status</font></th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                                
               
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM restaurant_bookings ORDER BY booking_id DESC;");
                
                boolean recordsFound = false;
                while(rs.next()) {
                                       
                    String statusValue = rs.getString("status");
                    String statusColor = "orange"; 
                    
                    if("Approved".equalsIgnoreCase(statusValue)) {
                        statusColor = "green";
                    } else if("Rejected".equalsIgnoreCase(statusValue) || "Cancelled".equalsIgnoreCase(statusValue)) {
                        statusColor = "red";
                    }
        %>
                    <tr>
                        <td align="center"><%= rs.getInt("booking_id") %></td>
                        <td><%= rs.getString("customer_name") %></td>
                        <td align="center"><%= rs.getString("restaurant_name") %></td>
                        <td align="center"><%= rs.getString("booking_date") %></td>
                        <td align="center"><%= rs.getInt("booking_time") %></td>
                        <td align="center"><%= rs.getInt("no_of_persons") %></td>
                        <td align="center"><b><font color="<%= statusColor %>"><%= statusValue %></font></b></td>
                    </tr>
        <%
                }
              
                
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='6' align='center' style='color:red;'>System Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
    
    <br><br>
    <table border="0">
        <tr><td><a href="welcome.jsp">GO Back</a></td></tr>
    </table>
</center>
</body>
</html>