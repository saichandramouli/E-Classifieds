<%-- 
    Document   : admincinemaviewtabledisplaycon
    Created on : Apr 21, 2024, 2:33:31 PM
    Author     : arana
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body> <center>
        <h1>theatre name</h1>
        <form action="admincinemaviewtable.jsp" method="post">
    <table>
        <tr><h4> ENTER THEATRE NAME</h4>
                <td>
                    Id: </td><td>
                    <input type="name" name="Theatrename">
                </td>
            </tr>
            <tr>
                <td>
                </td><td>
                    <input type="submit" value="Search">
                     <input type="submit" value="cancel">
                </td>
            </tr>
        </table></center>
        </form>
    </body>
</html>
