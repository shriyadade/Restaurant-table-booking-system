<html>
<body bgcolor="beige" text="brown">
<%
String utype=request.getParameter("t1");
String uname=request.getParameter("t2");
String pwd=request.getParameter("t3");

if(uname.length()!=0)
{
if(pwd.length()!=0)
{
if(utype.equals("Admin")
{
if(uname.equals("Admin") && pwd.equals("Admin"))
{
response.sendRedirect("AdminPage.jsp");
session.setAttribute("name","Administarator");
}
else
{
out.println("Invalid User Name/Password");
}
}
else if(utype.equals("Staff")
{
}
else if(utype.equals("Student")
{
}

}
else
{
out.println("Password Not Specified");
}

}
else if(
else
{
out.println("USERNAME Not Specified");
}
%>
<br>
<a href='index.jsp'> click here </a> to back
</body>
</html>