<%-- 
    Document   : admincinemaviewtabledelete
    Created on : Apr 21, 2024, 2:32:30 PM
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
    int a=st.executeUpdate("delete from cinemacon where uid="+key);
    if(a!=0)
    {
        response.sendRedirect("admincinemaviewtable.jsp?msg=Successfully deleted");
    } else
    {
       response.sendRedirect("admincinemaviewtable.jsp?msg=Delete fail"); 
    }} catch(Exception e)
               {
e.printStackTrace();
                    
}
%>
