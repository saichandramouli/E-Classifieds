<%-- 
    Document   : adminRentalupdatecon
    Created on : Apr 21, 2024, 2:25:26 PM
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
String house_no=request.getParameter("house_no");        
String owner_name=request.getParameter("owner_name");
String facilities_of_house=request.getParameter("facilities_of_house");
String address=request.getParameter("address");
String location=request.getParameter("location");
String rent=request.getParameter("rent");
String rent_in_advance=request.getParameter("rent_in_advance");
String city=request.getParameter("city");
String contact_no=request.getParameter("contact_no");
%>
<%
try{   
    Class.forName("com.mysql.jdbc.Driver");
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    Statement st=con.createStatement();
    int a=st.executeUpdate("update rentals set uid='"+uid+"',house_no='"+house_no+"',owner_name='"+owner_name+"',facilities_of_house='"+facilities_of_house+"',address='"+address+"',location='"+location+"',rent='"+rent+"',rent_in_advance='"+rent_in_advance+"',city='"+city+"',contact_no='"+contact_no+"' where uid='"+uid+"'");
    if(a!=0)
               {
        response.sendRedirect("adminRentalviewtable.jsp?msg=updated successfully");
    }
       else{
        response.sendRedirect("adminRentalviewtable.jsp?msg=not updated");
       }
            }catch(Exception w)
               {
w.printStackTrace();

}
%>
