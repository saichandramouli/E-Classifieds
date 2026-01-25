<%-- 
    Document   : viewjobstable
    Created on : Apr 21, 2024, 5:46:11 PM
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
        <title>jods details</title>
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
       <u> <h1>JOBS DETAILS</h1></u>

       <table border="1">
<tr><br>
<th>Jobcode</th>
<th>Jobname</th>
<th>Qualification</th>
<th>Requiredskills</th>
<th>Responsibilities</th>
<th>Experience</th>
<th>Noofvacancies</th>
<th>Lastdate</th>
<th>Contactnumber</th>
</tr>
<%
try{
    String s=request.getParameter("Jobname");
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    
    Statement st=con.createStatement();
    //st.executeUpdate("insert into admin values('"+name+"','"+pass+"')");
    ResultSet rs=st.executeQuery("select *from jbcon where Jobname='"+s+"'");
    //if(name.equals("admin") & pass.equals("admin"))
        while(rs.next())
         {
String a=rs.getString("Jobcode"); 
String b=rs.getString("Jobname");
String c=rs.getString("Qualification");
String d=rs.getString("Requiredskills");
String e=rs.getString("Responsibilities");
String f=rs.getString("Experience");
String g=rs.getString("Noofvacancies");
String h=rs.getString("Lastdate");
String i=rs.getString("Contactnumber");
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