<%-- 
    Document   : registerloginviewcon
    Created on : Apr 21, 2024, 3:04:31 PM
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
    
     String s=request.getParameter("username"); 
String s1=request.getParameter("password");
String s2=request.getParameter("email");
String s3=request.getParameter("contactnum");

%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    Statement st=con.createStatement();
    st.executeUpdate("insert into userreg (username,password,email,contactnum) values('"+s+"','"+s1+"','"+s2+"','"+s3+"')");
         
    response.sendRedirect("index.jsp?msg=Register successfully");

}catch(Exception e)
               {
e.printStackTrace();
}
    

%>
