<%-- 
    Document   : adminuniversityupdatetable
    Created on : Apr 21, 2024, 2:46:06 PM
    Author     : arana
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
        String uid=request.getParameter("uid");
        String UniversityId=request.getParameter("UniversityId");
        String UniversityName=request.getParameter("UniversityName");
        String UniversityLocation=request.getParameter("UniversityLocation");
        String UniversityAddress=request.getParameter("UniversityAddress");
        String WebaddressofUniversity=request.getParameter("WebaddressofUniversity");
        String AboutCollege=request.getParameter("AboutCollege");
        String EstablishedDate=request.getParameter("EstablishedDate");

        %>
        <form action="adminuniversityupdatecon.jsp" method="post">
            <table>
                
               <tr><td>uid </td><td><input type="text" value="<%=uid%>" name="uid"> </td>
                   <tr><td>UniversityId </td><td><input type="text" value="<%=UniversityId%>" name="UniversityId"> </td>
                   <tr><td>UniversityName </td><td><input type="text" value="<%=UniversityName%>" name="UniversityName"> </td>
                       <tr><td>UniversityLocation </td><td><input type="text" value="<%=UniversityLocation%>" name="UniversityLocation"> </td>
                       <tr><td>UniversityAddress </td><td><input type="text" value="<%=UniversityAddress%>" name="UniversityAddress"> </td>
                           <tr><td>WebaddressofUniversity</td><td><input type="text" value="<%=WebaddressofUniversity%>" name="WebaddressofUniversity"> </td>
                               <tr><td>AboutCollege</td><td><input type="text" value="<%=AboutCollege%>" name="AboutCollege"> </td>
                             <tr><td>EstablishedDate</td><td><input type="text" value="<%=EstablishedDate%>" name="EstablishedDate"> </td>
                               <tr><td> <input type="submit" value="update"></td></tr>
            </table>
        </form>
                            </body>
</html>