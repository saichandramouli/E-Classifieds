<%-- 
    Document   : recon
    Created on : Apr 21, 2024, 3:03:29 PM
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
     String s1=request.getParameter("Plotno");
     String s2=request.getParameter("Ownersname"); 
String s3=request.getParameter("Facilities");
String s4=request.getParameter("Address");
String s5=request.getParameter("Location");
String s6=request.getParameter("Landinacres");
String s7=request.getParameter("City");
String s8=request.getParameter("Contactnumber");

%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    PreparedStatement ps=con.prepareStatement("insert into recon values(?,?,?,?,?,?,?,?,?)");
    ps.setString(1, s);
     ps.setString(2, s1);
      ps.setString(3, s2);
       ps.setString(4, s3);
        ps.setString(5, s4);
         ps.setString(6, s5);
          ps.setString(7, s6);
           ps.setString(8, s7);
           ps.setString(9, s8);
            ps.executeUpdate();
          response.sendRedirect("index.jsp?msg=Register successfully");

}catch(Exception e)
               {
e.printStackTrace();
}
    

%>