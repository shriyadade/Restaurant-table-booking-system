<html>
    <body bgcolor="beige" text="brown">
        <center>
        <h1> RESTAURANT TABLE BOOKING </h1>
               <form action="booking.jsp">
        <table border="1" style='position:absolute;top:150pt;left:600pt;'>
            <tr>
                <th> User Type </th>
                <td><select name="t1">
                        <option>----Select----</option>
                        <option>Admin</option>
                        <option>Customer/User</option>
                                            </select>
                </td>
            </tr>
            <tr>
                <th> User Name </th>
                <td><input type="text" name="t2">
                </td>
            </tr>
            <tr>
                <th> Password </th>
                <td><input type="password" name="t3">
                </td>
            </tr>
        </table>
        <input type="submit" value="LOGIN"
        style='position:absolute;top:220pt;left:670pt;'>
        </form>

        <img src="restaurant.jpg" width=600 height=400
        style='position:absolute;top:100pt;left:100pt;'>

        <h2>
            <a href='register.jsp' style='position:absolute;top:220pt;left:720pt;'>register</a>
        </h2>
        </center>
    </body>
</html>