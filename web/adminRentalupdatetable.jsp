<%-- 
    Document   : adminRentalupdatetable
    Created on : Apr 21, 2024, 2:26:21 PM
    Author     : arana
--%>
<%-- 
    Document   : adminRentalupdatetable
    Created on : 19-Apr-2024, 09:17:58
    Author     : dell
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
         <style> 
               
              
           
            body{
                  background-image:url("image/cinema.jpg");
                
                   height: 120vh;
              background-size: cover;
              background-position: center;
              background-repeat: no-repeat;
              min-height:50px; 
            } 
            
         .menu ul{
             
              float: right;
              list-style-type: none;
              margin-top: 20px;
              min-height: 400px;
              margin-left: 30px;
              font-size: 14px;    
          }
          ul li{
              display:inline-block;
              color: white;
          }
          ul li a{
              text-decoration: none;
              color: white;
              padding: 5px 20px;
              border: 4px solid transparent;
              transition: 0.5 ease;
          }
          ul li a:hover{
              background-color:white;
              color: black;
          } 
           ul li.active a{
              background-color:white;
              color: black;
           }
           
           .main{
               max-width: 1200px;
               margin: auto;
           }
           .title{
               position: absolute;
               top: 40%;
               left: 50%;
               transform: translate(-50%,-50%);
           }
           .title h1{
               color: white;
               font-size: 70px;
           }
           
           .sub-menu{
               display: none;
               top:1%;
               position: relative;     
           }
           .sub-menu ul{
               position: absolute;
           }
           .main ul li:hover .sub-menu{
               display: block;
               position: absolute;
               background-color: rgb(0, 45, 117);
               margin-top: 30px;
               margin-left: -8px;
           }
           .main ul li:hover .sub-menu ul{
               display: block;
               margin: 5px;
           }
          .main ul li:hover .sub-menu ul li{
              width:75px;
              padding: 5px;
              border-bottom: 1px white;
              background: transparent;
              transition: 0.4 ease;
              text-align: left;
              border-radius: 0px;  
          }
 .login-container {
    
    background-color: #ffffff;
     font-family: Arial, sans-serif;
    display: flex;
   
    height: 75vh;
    margin-top: 0%;
   
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    width: 350px;
    text-align: left;
    

h1 {
    margin-top: 1px;
    margin-bottom: 2px;
}

input[type="text"],
input[type="int"],
input[type="tel"],
input[type="date"],
input[type="time"]
{
    width: 100%;
    padding: 7px;
    margin-bottom: 10px;
    border: 1px solid #ccc;
    border-radius: 3px;
}

button {
    background-color: black;
    color: #ffffff;
    border: none;
    padding: 10px 20px;
    border-radius: 3px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

button:hover {
    background-color: #0056b3;
}
   
        </style>
    </head>
    <body>
        <%
        String uid=request.getParameter("uid");
        String house_no=request.getParameter("house_no");
        String owner_name=request.getParameter("owner_name");
        String facilities_of_house=request.getParameter("facilities_of_house");
        String address=request.getParameter("address");
        String location=request.getParameter("location");
        String rent=request.getParameter("rent");
        String rent_in_advance=request.getParameter("rent_in_advance");
        String city=request.getParameter("city");
        String contact_no=request.getParameter("contact_no");
%>

     <center><div class="login-container">
        <form action="adminRentalupdatecon.jsp" method="post">
            <center><h1>Rental update form</h1></center>
            <table>
                
               <tr><td>uid </td><td><input type="text" value="<%=uid%>" name="uid"> </td>
                   <tr><td>House no </td><td><input type="text" value="<%=house_no%>" name="house_no"> </td>
                   <tr><td>owner_name </td><td><input type="text" value="<%=owner_name%>" name="owner_name"> </td>
                       <tr><td>facilities_of_house </td><td><input type="text" value="<%=facilities_of_house%>" name="facilities_of_house"> </td>
                       <tr><td>address </td><td><input type="text" value="<%=address%>" name="address"> </td>
                           <tr><td>location</td><td><input type="text" value="<%=location%>" name="location"> </td>
                               <tr><td>rent</td><td><input type="text" value="<%=rent%>" name="rent"> </td>
                             <tr><td>rent_in_advance</td><td><input type="rent_in_advance" value="<%=rent_in_advance%>" name="rent_in_advance"> </td>
                             <tr><td>city</td><td><input type="rent_in_advance" value="<%=city%>" name="city"> </td>
                                 <tr><td>contact_no</td><td><input type="contact_no" value="<%=rent_in_advance%>" name="contact_no"> </td>
                             
            </table><br><br>
                                 <tr><td> <center><button type="submit" value="update"> update</button></center></td></tr>
        </form>
                 </div>    
     </center>
     </body>
</html>