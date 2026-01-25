<%-- 
    Document   : unidetcon
    Created on : Apr 21, 2024, 3:09:26 PM
    Author     : arana
--%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="javax.naming.spi.DirStateFactory.Result"%>


<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
     String s=request.getParameter("uid");
     String s1=request.getParameter("UniversityId");
     String s2=request.getParameter("UniversityName"); 
String s3=request.getParameter("UniversityLocation");
String s4=request.getParameter("UniversityAddress");
String s5=request.getParameter("WebaddressofUniversity");
String s6=request.getParameter("AboutCollege");
String s7=request.getParameter("EstablishedDate");    
%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    PreparedStatement ps=con.prepareStatement("insert into unidetcon values(?,?,?,?,?,?,?,?)");
    ps.setString(1, s);
     ps.setString(2, s1);
      ps.setString(3, s2);
       ps.setString(4, s3);
        ps.setString(5, s4);
         ps.setString(6, s5);
          ps.setString(7, s6);
          ps.setString(8, s7);
          ps.executeUpdate();
          response.sendRedirect("edu.jsp?msg=Register successfully");

}catch(Exception e)
               {
e.printStackTrace();
}
%>
