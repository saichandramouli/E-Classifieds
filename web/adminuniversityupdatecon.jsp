<%-- 
    Document   : adminuniversityupdatecon
    Created on : Apr 21, 2024, 2:45:26 PM
    Author     : arana
--%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
String uid=request.getParameter("uid");
String UniversityId=request.getParameter("UniversityId");        
String UniversityName=request.getParameter("UniversityName");
String UniversityLocation=request.getParameter("UniversityLocation");
String UniversityAddress=request.getParameter("UniversityAddress");
String WebaddressofUniversity=request.getParameter("WebaddressofUniversity");
String AboutCollege=request.getParameter("AboutCollege");
String EstablishedDate=request.getParameter("EstablishedDate");
%>
<%
try{   
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    Statement st=con.createStatement();
    int a=st.executeUpdate("update unidetcon set uid='"+uid+"',UniversityId='"+UniversityId+"',UniversityName='"+UniversityName+"',UniversityLocation='"+UniversityLocation+"',UniversityAddress='"+UniversityAddress+"',WebaddressofUniversity='"+WebaddressofUniversity+"',AboutCollege='"+AboutCollege+"',EstablishedDate='"+EstablishedDate+"' where uid='"+uid+"'");
    if(a!=0)
               {
        response.sendRedirect("adminuniversityviewtable.jsp?msg=updated successfully");
    }
       else{
        response.sendRedirect("adminuniversityviewstable.jsp?msg=not updated");
       }
            }catch(Exception w)
               {
w.printStackTrace();

}
%>