<html>
    <body bgcolor="beige" text="brown">
        <%@ page import="java.sql.*" %>
        <%
            String s1 = request.getParameter("t1");  
            String s2 = request.getParameter("t2");  
            String s3 = request.getParameter("t3");  
            String s4 = request.getParameter("t4");  
            String s5 = request.getParameter("t5");  
            String s6 = request.getParameter("t6");  
            String s7 = request.getParameter("t7");  
            String s8 = request.getParameter("t8");  
            String s9 = request.getParameter("t9");  
            String s10 = request.getParameter("t10"); 

            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mydb", "root", "Shriyadade05");
                
                PreparedStatement pst = con.prepareStatement("insert into staff values(?,?,?,?,?,?,?,?,?,?,?)");
                
                pst.setInt(1, Integer.parseInt(s1));
                pst.setString(2, s2);
                pst.setString(3, s3);
                pst.setString(4, s4);
                pst.setString(5, s5);
                pst.setString(6, s6);
                pst.setString(7, s7);
                pst.setString(8, s8);
                pst.setString(9, s9);
                pst.setString(10, s10);
                pst.setString(11, "Active");
                
                int x = pst.executeUpdate();
                if (x > 0) {
                    out.println("<h2>Registration Successful!</h2>");
                } else {
                    out.println("<h2>Registration Failed. Please try again.</h2>");
                }
                
                pst.close();
                con.close();
                
            } catch(NumberFormatException nfe) {
                out.println("<h2>Error: Staff ID must be a valid number!</h2>");
            } catch(Exception e) {
                out.println("<h2>Database Error: " + e.getMessage() + "</h2>"+e);
            }
        %>
    </body>
</html>