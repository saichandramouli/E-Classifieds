<%-- 
    Document   : viewrentaltable
    Created on : Apr 21, 2024, 5:48:00 PM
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
        <title>rental details</title>
       <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            color: black;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: black;
        }

        table {
            width: 90%;
            border-collapse: collapse;
            margin: 20px 0;
        }

        th, td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid black;
        }

        th {
            background-color: burlywood;
        }

        tr:nth-child(even) {
            background-color: whitesmoke;
        }

        a {
            text-decoration: none;
            color: black;
        }

        a:hover {
            text-decoration: underline;
            color: purple;
        }
        .button{
             
               position: absolute;
             margin-top: 2%;
            
              margin-left: 50%;
              margin-right: 50%;
               transform: translate(-50%,-50%);
           }
           .btn{
               border: 1px solid black;
               padding: 5px 20px;
               color: black;
               transition: 0.5 ease;
               font-size: 18px;  
               text-decoration: none;
                border-radius: 30px;
                background-color: purple;
           }
           .btn:hover{
               background-color: none;
               color: black;
           }
        </style>
    </head>
    <body>
        <center>
       <u> <h1>RENTAL DETAILS</h1></u>

       <table border="1">
<tr><br>
<th>house_no</th>
<th>house_no</th>
<th>facilities_of_house</th>
<th>address</th>
<th>location</th>
<th>rent</th>
<th>rent_in_advance</th>
<th>city</th>
<th>contact_no</th>
</tr>
<%
try{
    String s=request.getParameter("house_no");
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    
    Statement st=con.createStatement();
    //st.executeUpdate("insert into admin values('"+name+"','"+pass+"')");
    ResultSet rs=st.executeQuery("select *from rentals where house_no='"+s+"'");
    //if(name.equals("admin") & pass.equals("admin"))
        while(rs.next())
         {
String a=rs.getString("house_no"); 
String b=rs.getString("house_no");
String c=rs.getString("facilities_of_house");
String d=rs.getString("address");
String e=rs.getString("location");
String f=rs.getString("rent");
String g=rs.getString("rent_in_advance");
String h=rs.getString("city");
String i=rs.getString("contact_no");
%>
<tr>
<td><%=a%></td>    
<td><%=b%></td>
<td><%=c%></td>
<td><%=d%></td>
<td><%=e%></td>
<td><%=f%></td>
<td><%=g%></td>
<td><%=h%></td>
<td><%=i%></td>
</tr>
<%
}
}catch(Exception e)           
         {
e.printStackTrace();
}
    
%><br>
       </table>
       <div  class="button">
 <a href="home.jsp" class="btn">Back</a>
     </div>
    </body></center><br>
</html>