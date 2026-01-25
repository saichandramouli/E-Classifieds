package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.DriverManager;
import java.sql.Connection;

public final class adminRentalviewtable_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("    <head>\n");
      out.write("        <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("        <title>rental details</title>\n");
      out.write("        <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-color: white;\n");
      out.write("            color: black;\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        h1 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: black;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        table {\n");
      out.write("            width: 90%;\n");
      out.write("            border-collapse: collapse;\n");
      out.write("            margin: 20px 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        th, td {\n");
      out.write("            padding: 8px;\n");
      out.write("            text-align: left;\n");
      out.write("            border-bottom: 1px solid black;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        th {\n");
      out.write("            background-color: burlywood;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        tr:nth-child(even) {\n");
      out.write("            background-color: whitesmoke;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        a {\n");
      out.write("            text-decoration: none;\n");
      out.write("            color: black;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        a:hover {\n");
      out.write("            text-decoration: underline;\n");
      out.write("            color: purple;\n");
      out.write("        }\n");
      out.write("        .button{\n");
      out.write("             \n");
      out.write("               position: absolute;\n");
      out.write("             margin-top: 2%;\n");
      out.write("            \n");
      out.write("              margin-left: 50%;\n");
      out.write("              margin-right: 50%;\n");
      out.write("               transform: translate(-50%,-50%);\n");
      out.write("           }\n");
      out.write("           .btn{\n");
      out.write("               border: 1px solid black;\n");
      out.write("               padding: 5px 20px;\n");
      out.write("               color: white;\n");
      out.write("               transition: 0.5 ease;\n");
      out.write("               font-size: 18px;  \n");
      out.write("               text-decoration: none;\n");
      out.write("                border-radius: 30px;\n");
      out.write("                background-color: black;\n");
      out.write("           }\n");
      out.write("           .btn:hover{\n");
      out.write("               background-color: none;\n");
      out.write("             \n");
      out.write("           }\n");
      out.write("        </style>\n");
      out.write("        <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>\n");
      out.write("    </head>\n");
      out.write("    <body>\n");
      out.write("        <center>\n");
      out.write("       <u> <h1>RENTAL DETAILS</h1></u>\n");
      out.write("\n");
      out.write("       <table border=\"1\">\n");
      out.write("<tr><br>\n");
      out.write("<th>uid</th>\n");
      out.write("<th>house_no</th>\n");
      out.write("<th>owner_name</th>\n");
      out.write("<th>facilities_of_house</th>\n");
      out.write("<th>address</th>\n");
      out.write("<th>location</th>\n");
      out.write("<th>rent</th>\n");
      out.write("<th>rent_in_advance</th>\n");
      out.write("<th>city</th>\n");
      out.write("<th>contact_no</th>\n");
      out.write("<th>update</th>\n");
      out.write("<th>delete</th>\n");
      out.write("</tr>\n");

try{
    String s=request.getParameter("house_no");
    Class.forName("com.mysql.jdbc.Driver");
    
    Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/eclassifieds","root","Mouli@03");
    
    Statement st=con.createStatement();
    //st.executeUpdate("insert into admin values('"+name+"','"+pass+"')");
    ResultSet rs=st.executeQuery("select *from rentals where house_no='"+s+"'");
    //if(name.equals("admin") & pass.equals("admin"))
        while(rs.next())
         {
  int id=rs.getInt("uid");
String a=rs.getString("house_no"); 
String b=rs.getString("owner_name");
String c=rs.getString("facilities_of_house");
String d=rs.getString("address");
String e=rs.getString("location");
String f=rs.getString("rent");
String g=rs.getString("rent_in_advance");
String h=rs.getString("city");
String i=rs.getString("contact_no");

      out.write("\n");
      out.write("<tr>\n");
      out.write("<td>");
      out.print(id);
      out.write("</td>\n");
      out.write("<td>");
      out.print(a);
      out.write("</td>    \n");
      out.write("<td>");
      out.print(b);
      out.write("</td>\n");
      out.write("<td>");
      out.print(c);
      out.write("</td>\n");
      out.write("<td>");
      out.print(d);
      out.write("</td>\n");
      out.write("<td>");
      out.print(e);
      out.write("</td>\n");
      out.write("<td>");
      out.print(f);
      out.write("</td>\n");
      out.write("<td>");
      out.print(g);
      out.write("</td>\n");
      out.write("<td>");
      out.print(h);
      out.write("</td>\n");
      out.write("<td>");
      out.print(i);
      out.write("</td>\n");
      out.write("<td><a href=\"adminRentalupdatetable.jsp?uid=");
      out.print(id);
      out.write("&house_no=");
      out.print(a);
      out.write("&owner_name=");
      out.print(b);
      out.write("&facilities_of_house=");
      out.print(c);
      out.write("&address=");
      out.print(d);
      out.write("&location=");
      out.print(e);
      out.write("&rent=");
      out.print(f);
      out.write("&rent_in_advance=");
      out.print(g);
      out.write("&city=");
      out.print(h);
      out.write("&contact_no=");
      out.print(i);
      out.write("\">update <i class='bx bxs-edit-alt'></i></a></td>\n");
      out.write("<td><a href=\"adminRentalviewtabledelete.jsp?uid=");
      out.print(id);
      out.write("\">delete <i class='bx bxs-trash-alt'></i></a></td>\n");
      out.write("</tr>\n");

}
}catch(Exception e)           
         {
e.printStackTrace();
}
    

      out.write("<br>\n");
      out.write("       </table>\n");
      out.write("       <div  class=\"button\">\n");
      out.write(" <a href=\"home.jsp\" class=\"btn\">Back</a>\n");
      out.write("     </div>\n");
      out.write("    </body></center><br>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
