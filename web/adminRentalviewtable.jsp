<%-- 
    Document   : adminRentalviewtable
    Created on : Apr 21, 2024, 2:26:58 PM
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
               color: white;
               transition: 0.5 ease;
               font-size: 18px;  
               text-decoration: none;
                border-radius: 30px;
                background-color: black;
           }
           .btn:hover{
               background-color: none;
             
           }
        </style>
        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    </head>
    <body>
        <center>
       <u> <h1>RENTAL DETAILS</h1></u>

       <table border="1">
<tr><br>
<th>uid</th>
<th>house_no</th>
<th>owner_name</th>
<th>facilities_of_house</th>
<th>address</th>
<th>location</th>
<th>rent</th>
<th>rent_in_advance</th>
<th>city</th>
<th>contact_no</th>
<th>update</th>
<th>delete</th>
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
  int id=rs.getInt("uid");
String a=rs.getString("house_no"); 
String b=rs.getString("owner_name");
String c=rs.getString("facilities_of_house");
String d=rs.getString("address");
String e=rs.getString("location");
String f=rs.getString("rent");
String g=rs.getString("rent_in_advance");
String h=rs.getString("city");
String i=rs.getString("contact_no");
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
<td><a href="adminRentalupdatetable.jsp?uid=<%=id%>&house_no=<%=a%>&owner_name=<%=b%>&facilities_of_house=<%=c%>&address=<%=d%>&location=<%=e%>&rent=<%=f%>&rent_in_advance=<%=g%>&city=<%=h%>&contact_no=<%=i%>">update <i class='bx bxs-edit-alt'></i></a></td>
<td><a href="adminRentalviewtabledelete.jsp?uid=<%=id%>">delete <i class='bx bxs-trash-alt'></i></a></td>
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
