<%-- 
    Document   : cinemacon
    Created on : Apr 21, 2024, 2:54:41 PM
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
     String s1=request.getParameter("Theatrename");
     String s2=request.getParameter("Nameofthemovie"); 
String s3=request.getParameter("Duration");
String s4=request.getParameter("Priceofticket");
String s5=request.getParameter("Location");
String s6=request.getParameter("Parkingavailability");
String s7=request.getParameter("Seatingcapacity");
String s8=request.getParameter("City");
String s9=request.getParameter("Contactnumber");

%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    PreparedStatement ps=con.prepareStatement("insert into cinemacon values(?,?,?,?,?,?,?,?,?,?)");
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