<%-- 
    Document   : admincourseviewtabledelete
    Created on : Apr 21, 2024, 2:36:35 PM
    Author     : arana
--%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.DriverManager"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
 int key=Integer.parseInt(request.getParameter("uid"));
    System.out.println(key);
try{
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection( "jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    Statement st=con.createStatement();
    int a=st.executeUpdate("delete from coudetcon where uid="+key);
    if(a!=0)
    {
        response.sendRedirect("admincourseviewtable.jsp?msg=Successfully deleted");
    } else
    {
       response.sendRedirect("admincourseviewtable.jsp?msg=Delete fail"); 
    }} catch(Exception e)
               {
e.printStackTrace();
                    
}
%>