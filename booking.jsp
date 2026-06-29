<html>
    <body bgcolor="beige" text="brown">
        <center><h1>
        <%
            String utype=request.getParameter("t1");
            String uname=request.getParameter("t2");
            String pwd=request.getParameter("t3");
            if(uname.length()!=0)
            {
                if(pwd.length()!=0){
                    if(utype.equals("Admin")){
                        if(uname.equals("Admin")&& pwd.equals("Admin")){
                        response.sendRedirect("AdminPage.jsp");
                        session.setAttribute("name","Administrator");
                    }else{
                        out.println("Invalid User Name/Password");
                    }
                }
                    else if(utype.equals("Customer/User")){
                          if(uname.equals("User")&& pwd.equals("User")){
                        response.sendRedirect("UserPage.jsp");
                        session.setAttribute("name","User");
                    }else{
                        out.println("Invalid User Name/Password");

                    }
}
                    else if(utype.equals("Manager")){
                         if(uname.equals("Manager")&& pwd.equals("Manager")){
                        response.sendRedirect("ManagerPage.jsp");
                        session.setAttribute("name","Manager");
                    }else{
                        out.println("Invalid User Name/Password");
                    }
}
                }
            }else{
                out.println("username not specified");
            }
        %>
        <br>
        <a href='index.jsp' style="color:brown">click here to go back</a>
        </h1>
        </center>
</body>
</html>