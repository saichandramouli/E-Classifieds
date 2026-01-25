<%-- 
    Document   : admincinemaviewtable
    Created on : Apr 21, 2024, 2:31:39 PM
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
        <title>cinema details</title>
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
       <u> <h1>CINEMA DETAILS</h1></u>

       <table border="1">
<tr><br>
<th>uid</th>
<th>Theatrename</th>
<th>Nameofthemovie</th>
<th>Duration</th>
<th>Priceofticket</th>
<th>Location</th>
<th>Parkingavailability</th>
<th>Seatingcapacity</th>
<th>City</th>
<th>Contactnumber</th>
<th>update</th>
<th>delete</th>
</tr>
<%
try{
    String s=request.getParameter("Theatrename");
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    
    Statement st=con.createStatement();
    //st.executeUpdate("insert into admin values('"+name+"','"+pass+"')");
    ResultSet rs=st.executeQuery("select *from cinemacon where Theatrename='"+s+"'");
    //if(name.equals("admin") & pass.equals("admin"))
        while(rs.next())
         {
  int id=rs.getInt("uid");
String a=rs.getString("Theatrename"); 
String b=rs.getString("Nameofthemovie");
String c=rs.getString("Duration");
String d=rs.getString("Priceofticket");
String e=rs.getString("Location");
String f=rs.getString("Parkingavailability");
String g=rs.getString("Seatingcapacity");
String h=rs.getString("City");
String i=rs.getString("Contactnumber");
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
<td><%=h%></td>
<td><%=i%></td>
<td>update <i class='bx bxs-edit-alt'></i></td>
<td><a href="admincinemaviewtabledelete.jsp?uid=<%=id%>">delete <i class='bx bxs-trash-alt'></i></a></td>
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