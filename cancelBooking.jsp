<%@ page import="java.sql.*" %>
<html>
<body bgcolor="beige" text="brown">
<center>
    <h1>RESTAURANT TABLE BOOKING</h1>
    <h3>Cancel Active Reservation</h3>
    <hr width="80%">
    
    <%
        // Processing the cancellation request when the user clicks the link
        String cancelId = request.getParameter("cancelId");
        if(cancelId != null) {
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                

                
                // Update statement to switch state to Cancelled instead of deleting the history record entirely
                PreparedStatement ps = con.prepareStatement("UPDATE restaurant_bookings SET status='Cancelled' WHERE booking_id=?");
                ps.setInt(1, Integer.parseInt(cancelId));
                
                int updatedRows = ps.executeUpdate();
                if(updatedRows > 0) {
                    out.println("<p style='color:green; font-weight:bold;'>Booking #" + cancelId + " was cancelled successfully.</p>");
                }
                con.close();
            } catch(Exception e) {
                out.println("<p style='color:red;'> System error processing cancel action: " + e.getMessage() + "</p>");
            }
        }
    %>
    
    <!-- Table displaying active items that can be cancelled -->
    <table border="1" cellpadding="10" cellspacing="0" width="75%">
        <tr bgcolor="brown">
            <th><font color="beige">Booking ID</font></th>
            <th><font color="beige">Customer Name</font></th>
            <th><font color="beige">Reservation Details</font></th>
            <th><font color="beige">Current Status</font></th>
            <th><font color="beige">Action</font></th>
        </tr>
        <%
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                
                // Only pull up reservations that are not already cancelled or rejected
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM restaurant_bookings WHERE status='Pending' OR status='Approved' ORDER BY booking_id DESC");
                
                boolean rowsExist = false;
                while(rs.next()) {
                    rowsExist = true;
                    int id = rs.getInt("booking_id");
        %>
                    <tr>
                        <td align="center"><%= id %></td>
                        <td><%= rs.getString("customer_name") %></td>
                        <td>Date: <%= rs.getString("booking_date") %> | Time: <%= rs.getString("booking_time") %> | Guests: <%= rs.getInt("no_of_persons") %></td>
                        <td align="center" style="color:orange; font-weight:bold;"><%= rs.getString("status") %></td>
                        <td align="center">
                            <a href="cancelBookings.jsp?cancelId=<%= id %>" onclick="return confirm('Are you sure you want to cancel this booking?');">Cancel Reservation</a>
                        </td>
                    </tr>
        <%
                }
                if(!rowsExist) {
                    out.println("<tr><td colspan='5' align='center'>No active reservations available to cancel.</td></tr>");
                }
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='5' align='center' style='color:red;'>Error loading tables: " + e.getMessage() + "</td></tr>");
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