<%-- 
    Document   : userloginviewcon
    Created on : Apr 21, 2024, 5:36:51 PM
    Author     : arana
--%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
     String s=request.getParameter("username");
     String s1=request.getParameter("password"); 
    
%>
<%
try{
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    
    Statement st=con.createStatement();
    ResultSet rs=st.executeQuery("select *from userreg where username='"+s+"' and  password='"+s1+"'");
    if(rs.next())
               {
    response.sendRedirect("usermenupage.jsp");
    }else
               {
    response.sendRedirect("userloginview1.jsp");
    }

}catch(Exception e)
               {
e.printStackTrace();
}
    
%>