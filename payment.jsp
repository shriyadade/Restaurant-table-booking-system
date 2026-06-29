<%@ page import="java.sql.*" %>
<html>
<body bgcolor="beige" text="brown">
<center>
    <h1>RESTAURANT TABLE BOOKING</h1>
    <h3>Reservation Fee Payment Processing</h3>
    <hr width="80%">
    
    <%
        // 1. Process the payment when the form is submitted
        String bookingId = request.getParameter("bookingId");
        if(bookingId != null) {
            String cardName = request.getParameter("cardName");
            try {
                 Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                
                // Update booking status to 'Paid' instead of 'Pending' or 'Approved'
                PreparedStatement ps = con.prepareStatement("UPDATE restaurant_bookings SET status='Paid' WHERE booking_id=?");
                ps.setInt(1, Integer.parseInt(bookingId));
                
                int result = ps.executeUpdate();
                if(result > 0) {
                    out.println("<p style='color:green; font-weight:bold;'>Payment authorized successfully! Booking #" + bookingId + " is now confirmed as Paid.</p>");
                }
                con.close();
            } catch(Exception e) {
                out.println("<p style='color:red;'>Payment processing failed: " + e.getMessage() + "</p>");
            }
        }
    %>
    
    <form method="post">
        <table border="1" cellpadding="10" cellspacing="5" width="50%">
            <tr bgcolor="brown">
                <td colspan="2" align="center"><font color="beige"><b>Payment Transaction</b></font></td>
            </tr>
            <tr>
                <td><b>Select Your Booking ID:</b></td>
                <td>
                    <select name="bookingId" required>
                        <option value="">-- Choose Active Booking --</option>
                        <%
                            // 2. Fetch only bookings that need payment (Pending or Approved status)
                            try {
                 Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                                Statement st = con.createStatement();
                                ResultSet rs = st.executeQuery("SELECT * from restaurant_bookings WHERE status='Pending' OR status='Approved'");
                                
                                while(rs.next()) {
                                    out.println("<option value='" + rs.getInt("booking_id") + "'>ID: " + rs.getInt("booking_id") + " (" + rs.getString("customer_name") + ")</option>");
                                }
                                con.close();
                            } catch(Exception e) {
                                out.println("<option disabled>Error loading bookings</option>");
                            }
                        %>
                    </select>
                </td>
            </tr>
            <tr>
                <td><b>Fixed Reservation Deposit:</b></td>
                <td><b>Rs.150</b></td>
            </tr>
            <tr>
                <td><b>Payment Method:</b></td>
                <td>
                    <input type="radio" name="method" checked> Credit/Debit Card <br>
                    <input type="radio" name="method"> Net Banking <br>
                    <input type="radio" name="method"> Digital UPI Wallet
                </td>
            </tr>
            <tr>
                <td><b>Card Holder / Account Name:</b></td>
                <td><input type="text" name="cardName" required></td>
            </tr>
            <tr>
                <td><b>Card / Account Number:</b></td>
                <td><input type="text" placeholder="xxxx-xxxx-xxxx-xxxx" required></td>
            </tr>
            <tr>
                <td colspan="2" align="center">
                    <input type="submit" value="Authorize Secure Payment">
                </td>
            </tr>
        </table>
    </form>
    
    <br><br>
    <table border="0">
        <tr><td><a href="welcome.jsp">GO BACK</a></td></tr>
    </table>
</center>
</body>
</html>