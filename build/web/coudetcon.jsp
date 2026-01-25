<%-- 
    Document   : coudetcon
    Created on : Apr 21, 2024, 2:58:12 PM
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
     String s1=request.getParameter("CourseId");
     String s2=request.getParameter("CourseName"); 
String s3=request.getParameter("NoofSeats");
String s4=request.getParameter("DurationofCourse");
String s5=request.getParameter("FeeDetails");
    
%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    PreparedStatement ps=con.prepareStatement("insert into coudetcon values(?,?,?,?,?,?)");
    ps.setString(1, s);
     ps.setString(2, s1);
      ps.setString(3, s2);
       ps.setString(4, s3);
        ps.setString(5, s4);
         ps.setString(6, s5);
          ps.executeUpdate();
          response.sendRedirect("edu.jsp?msg=Register successfully");

}catch(Exception e)
               {
e.printStackTrace();
}
    

%>