<%@ page import="java.sql.*" %>
<html>
<body bgcolor="beige" text="brown">
<center>
    <h1>RESTAURANT TABLE BOOKING</h1>
    <h3>Book Table </h3>
    <hr width="80%">
    
    <form method="post">
        <table border="0" cellpadding="5">
            <tr>
                <td><b>Search Restaurant:</b></td>
                <td><input type="text" name="searchQuery" required></td>
                <td><input type="submit" value="Search"></td>
            </tr>
        </table>
    </form>
    <br>
    
    <%
        String search = request.getParameter("searchQuery");
        if(search != null) {
    %>
            <table border="1" cellpadding="10" cellspacing="0" width="60%">
                <tr bgcolor="brown">
                    <th><font color="beige">Restaurant Name</font></th>
                    <th><font color="beige">Timings</font></th>
                    <th><font color="beige">Action</font></th>
                </tr>
    <%
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                PreparedStatement ps = con.prepareStatement("SELECT * FROM restaurant_info WHERE name LIKE ?");
                ps.setString(1, "%" + search + "%");
                ResultSet rs = ps.executeQuery();
                
                boolean found = false;
                while(rs.next()) {
                    found = true;
    %>
                    <tr>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("timings") %></td>
                        <td align="center"><a href="bookReserveTables.jsp">Book Table</a></td>
                    </tr>
    <%
                }
                if(!found) {
                    out.println("<tr><td colspan='3' align='center'>No restaurants found.</td></tr>");
                }
                con.close();
            } catch(Exception e) {
                out.println("<tr><td colspan='3' align='center'>Error: " + e.getMessage() + "</td></tr>");
            }
    %>
            </table>
    <%
        }
    %>
    
    <br><br>
    <table border="0">
        <tr><td><a href="UserPage.jsp"> Back to Customer Dashboard</a></td></tr>
    </table>
</center>
</body>
</html>