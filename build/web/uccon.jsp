<%-- 
    Document   : uccon
    Created on : Apr 21, 2024, 3:08:07 PM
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
     String s1=request.getParameter("Companyname");
     String s2=request.getParameter("Ownersname"); 
String s3=request.getParameter("Color");
String s4=request.getParameter("Mileage");
String s5=request.getParameter("Fueltype");
String s6=request.getParameter("Topspeed");
String s7=request.getParameter("Kilometersdriven");
String s8=request.getParameter("Servicesdone");
String s9=request.getParameter("Contactnumber");

%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    PreparedStatement ps=con.prepareStatement("insert into uccon values(?,?,?,?,?,?,?,?,?,?)");
    ps.setString(1, s);
     ps.setString(2, s1);
      ps.setString(3, s2);
       ps.setString(4, s3);
        ps.setString(5, s4);
         ps.setString(6, s5);
          ps.setString(7, s6);
           ps.setString(8, s7);
            ps.setString(9, s8);
            ps.setString(10, s9);
             ps.executeUpdate();
          response.sendRedirect("index.jsp?msg=Register successfully");

}catch(Exception e)
               {
e.printStackTrace();
}
    

%>