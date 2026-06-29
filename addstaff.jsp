<html>
    <body bgcolor="beige" text="brown">
        <center><h2> STAFF REGISTRATION
<form action="addstaff1.jsp">
        <table border="1" width="40%">
            <tr>
                <th> Staff Id</th>
                <td><input type="text" name="t1"></td>
            </tr>
            <tr>
                <th> Staff Name</th>
                <td><input type="text" name="t2"></td>
            </tr>
            <tr>
                <th> Contact No</th>
                <td><input type="number" name="t3"></td>
            </tr>
            <tr>
                <th> Staff Emal</th>
                <td><input type="email" name="t4"></td>
            </tr>
            <tr>
                <th> Date Of Birth</th>
                <td><input type="date" name="t5"></td>
            </tr>
            <tr>
                <th> Gender</th>
                <td><input type="radio" name="t6" value="Male"> Male
                    <input type="radio" name="t6" value="Female"> Female
                    <input type="radio" name="t6" value="Others"> Others
                </td>
            </tr>
<tr> 
<th> Upload Image</th>
<td><input type="file" name="t7"></td>
</tr>

<tr> 
<th> Joining date</th>
<%
java.text.SimpleDateFormat sd=new java.text.SimpleDateFormat("dd-MM-yyyy");
String str=sd.format(new java.util.Date()).toString();
%>
<td><input type="text" name="t8" value=<%= str%> readonly></td>
</tr>
<tr> 
<th> Department</th>
<td><select name="t9">
<option>---SELECT---</option>
<option>CSE</option>
<option>CSE-DS</option>
<option>EEE</option>
<option>CIVIL</option>
</td>
</tr>

<tr> 
<th> Password</th>
<td><input type="password" name="t10"></td>
</tr>

        </table>
<input type="submit" value="Register">
    </body>
</html>