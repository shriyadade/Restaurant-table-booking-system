<%@ page import="java.sql.*" %>
<html>
<body bgcolor="beige" text="brown">
<center>
    <h1>RESTAURANT TABLE BOOKING</h1>
    <h3>Cancel Active Reservation</h3>
    <hr width="80%">
    
    <%
        String cancelId = request.getParameter("cancelId");
        Connection con = null;
        
        try { 
            // 1. Establish a single, shared connection for the entire page lifecycle
             Class.forName("com.mysql.jdbc.Driver");
              con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
            
            // 2. Process cancellation immediately if parameter exists
            if(cancelId != null) {
                PreparedStatement ps = con.prepareStatement("UPDATE restaurant_bookings SET status='Cancelled' WHERE booking_id=?");
                ps.setInt(1, Integer.parseInt(cancelId));
                
                int updatedRows = ps.executeUpdate();
                if(updatedRows > 0) {
                    out.println("<p style='color:green; font-weight:bold;'>Booking #" + cancelId + " was cancelled successfully.</p>");
                }
                ps.close(); // Clean up statement resources early
            }
    %>
    
    <!-- Table listing active bookings that can be cancelled -->
    <table border="1" cellpadding="10" cellspacing="0" width="75%">
        <tr bgcolor="brown">
            <th><font color="beige">Booking ID</font></th>
            <th><font color="beige">Customer Name</font></th>
            <th><font color="beige">Reservation Details</font></th>
            <th><font color="beige">Current Status</font></th>
            <th><font color="beige">Action</font></th>
        </tr>
        <%
            // 3. Reuse the active connection 'con' to read fresh data
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM bookings WHERE status='Pending' OR status='Approved' ORDER BY booking_id DESC");
            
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
                        <a href="<%= request.getRequestURI() %>?cancelId=<%= id %>" onclick="return confirm('Are you sure you want to cancel this booking?');" style="color:red; font-weight:bold; text-decoration:none;">Cancel Reservation</a>
                    </td>
                </tr>
        <%
            }
                        
            // Clean up database resources
            rs.close();
            st.close();
            
        } catch(Exception e) {
            out.println("<p style='color:red;'> System Error: " + e.getMessage() + "</p>");
        } finally {
            // Safe resource closure pattern inside finally block
            if(con != null) {
                try { con.close(); } catch(SQLException se) { se.printStackTrace(); }
            }
        }
        %>
    </table>
    
    <br><br>
    <table border="0">
        <tr><td><a href="welcome.jsp">GO BACK</a></td></tr>
    </table>
</center>
</body>
</html>