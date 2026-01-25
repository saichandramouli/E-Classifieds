<%-- 
    Document   : admincollegeviewtable
    Created on : Apr 21, 2024, 2:34:12 PM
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
        <title>college details</title>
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
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    </head>
    <body>
        <center>
       <u> <h1>COLLEGE DETAILS</h1></u>

       <table border="1">
<tr><br>
<th>uid</th>
<th>CollegeId</th>
<th>CollegeName</th>
<th>CollegeLocation</th>
<th>CollegeAddress</th>
<th>WebaddressofCollege</th>
<th>AboutCollege</th>
<th>EstablishedDate</th>
<th>update</th>
<th>delete</th>
</tr>
<%
try{
    String s=request.getParameter("CollegeName");
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/sample","root","root");
    
    Statement st=con.createStatement();
    //st.executeUpdate("insert into admin values('"+name+"','"+pass+"')");
    ResultSet rs=st.executeQuery("select *from clgdetcon where CollegeName='"+s+"'");
    //if(name.equals("admin") & pass.equals("admin"))
        while(rs.next())
         {
int id=rs.getInt("uid");
String a=rs.getString("CollegeId"); 
String b=rs.getString("CollegeName");
String c=rs.getString("CollegeLocation");
String d=rs.getString("CollegeAddress");
String e=rs.getString("WebaddressofCollege");
String f=rs.getString("AboutCollege");
String g=rs.getString("EstablishedDate");
%>
<tr>
<td><%=id%></td>
<td><%=a%></td>    
<td><%=b%></td>
<td><%=c%></td>
<td><%=d%></td>
<td><%=e%></td>
<td><%=f%></td>
<td><%=g%></td>
<td>update <i class='bx bxs-edit-alt'></i></td>
<td><a href="admincollegeviewtabledelete.jsp?uid=<%=id%>">delete <i class='bx bxs-edit-alt'></i></a></td>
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