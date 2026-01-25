<%-- 
    Document   : registerviewtable
    Created on : Apr 21, 2024, 3:04:57 PM
    Author     : arana
--%>


<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>registrationviewtable</title>
    </head>
    <body>
<center><u><h1> Registration View Details</h1></u>
       <table border="1">
<tr><br>
<th>Username</th>
<th>password</th>
<th>Email</th>
<th>contactnum</th>
<th>update</th>
<th>delete</th>
</tr>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    
    Statement st=con.createStatement();
    //st.executeUpdate("insert into admin values('"+name+"','"+pass+"')");
    ResultSet rs=st.executeQuery("select *from userreg");
    //if(name.equals("admin") & pass.equals("admin"))
        while(rs.next())
         {
 
String a=rs.getString("Username");
String b=rs.getString("Password");
String c=rs.getString("Email");
String d=rs.getString("Contactnum");
%>
<tr>
<td><%=a%></td>    
<td><%=b%></td>
<td><%=c%></td>
<td><%=d%></td>

<td>update</td>
<td>delete</td>
</tr>
<%
}
}catch(Exception e)           
         {
e.printStackTrace();
}
    
%><br>
       </table>
    </body><br></center>
</html>