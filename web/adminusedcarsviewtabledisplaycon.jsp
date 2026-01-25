<%-- 
    Document   : adminusedcarsviewtabledisplaycon
    Created on : Apr 21, 2024, 2:51:47 PM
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
        <h1> Get Response</h1>
        <form action="adminusedcarsviewtable.jsp" method="post">
    <table>
        <tr><h4> ENTER COMPANY NAME</h4>
                <td>
                    Id: </td><td>
                    <input type="text" name="Companyname">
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