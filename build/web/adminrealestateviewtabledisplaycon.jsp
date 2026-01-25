<%-- 
    Document   : adminrealestateviewtabledisplaycon
    Created on : Apr 21, 2024, 2:44:14 PM
    Author     : arana
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
           <style>
         body{
                  background-image:url("image/realestate.jpg");
                   height: 80vh;
              background-size: cover;
              background-position: center;
              background-repeat: no-repeat;
              min-height:50px; 
            }
            
      .login-container {
    
    background-color: #ffffff;
     font-family: Arial, sans-serif;
    display: flex;
   
    height: 25vh;
    margin-top: 17%;
    
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    width: 280px;
    text-align: center;
    
}

h1 {
    margin-top: 0px;
    margin-bottom: 5px;
}

input[type="text"],
input[type="int"],
input[type="tel"]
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
    padding: 8px 15px;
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
  
       <center><div class="login-container">
        <form action="adminrealestateviewtable.jsp" method="post">
    <table>
        <center><h1 target="blank"> Enter Plot Name</h1><br><br></center>
                <td>
                    <b>Plot Name:</b></td><td>
                    <input type="text" name="Plotno">
                </td>
            </tr> </table><br>
            
                     <center><button type="submit">submit</button>&emsp;
                 <button type="reset" >Cancel</button></center>
            
           
       </center>
        </form>
        </div>
    </body>
</html>