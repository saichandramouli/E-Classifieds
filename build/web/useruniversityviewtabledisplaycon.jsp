<%-- 
    Document   : useruniversityviewtabledisplaycon
    Created on : Apr 21, 2024, 5:41:38 PM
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
                background-image:url("image/wallpaper.jpg");
                background-size:cover;
               background-image: center;
            }
            body {
    
    font-family: Arial, sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
    
}

.login-container {
    background-color: #ffffff;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    width: 300px;
    text-align: center;
}

h5 {
    margin-bottom: 20px;
}

input[type="text"],
input[type="password"],
input[type="email"]
{
    width: 100%;
    padding: 3px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 3px;
}

button {
    background-color: #007bff;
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
        <div class="login-container">
        <form action="universityviewtable.jsp" method="post">
            <center>   <h5>ENTER UNIVERSITY DETAILS</h5>
            <table>
                <tr>
                <td>University Name:</td><td>
    <input type="name" id="UniversityName" name="UniversityName" required>
                </td></tr>
           <tr>
                <td>
                </td><td>
                 <button type="submit">Submit</button>
                  <button type="reset">Cancel</button>
                  </td>
            </tr>
                   </table>
</form>
        </div>
    </body>
</html>