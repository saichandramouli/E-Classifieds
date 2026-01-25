<%-- 
    Document   : rentalscon
    Created on : Apr 21, 2024, 3:06:32 PM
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
     String s1=request.getParameter("house_no");
     String s2=request.getParameter("owner_name"); 
String s3=request.getParameter("facilities_of_house");
String s4=request.getParameter("address");
String s5=request.getParameter("location");
String s6=request.getParameter("rent");
String s7=request.getParameter("rent_in_advance");  
String s8=request.getParameter("city");   
String s9=request.getParameter("contact_no");  
%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    PreparedStatement ps=con.prepareStatement("insert into rentals values(?,?,?,?,?,?,?,?,?,?)");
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
          response.sendRedirect("index.jsp?msg=successfully");

}catch(Exception e)
               {
e.printStackTrace();
}
    
%>