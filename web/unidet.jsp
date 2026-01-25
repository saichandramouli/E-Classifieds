<%-- 
    Document   : unidet
    Created on : Apr 21, 2024, 3:08:46 PM
    Author     : arana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>


<html>
<head>
   
    <center>  <title> University Details </title>
        <style>
             body{
                  background-image:url("image/university.jpg");
                   height: 110vh;
              background-size: cover;
              background-position: center;
              background-repeat: no-repeat;
              min-height:50px; 
            } 
            
         .menu ul{
             
              float: right;
              list-style-type: none;
              margin-top: 20px;
              min-height: 400px;
              margin-left: 30px;
              font-size: 14px;    
          }
          ul li{
              display:inline-block;
              color: black;
          }
          ul li a{
              text-decoration: none;
              color: black;
              padding: 5px 20px;
              border: 4px solid transparent;
              transition: 0.5 ease;
          }
          ul li a:hover{
              background-color:black;
              color: white;
          } 
           ul li.active a{
              background-color:white;
              color: black;
           }
           
           .main{
               max-width: 1200px;
               margin: auto;
           }
           .title{
               position: absolute;
               top: 40%;
               left: 50%;
               transform: translate(-50%,-50%);
           }
           .title h1{
               color: white;
               font-size: 70px;
           }
           
           .sub-menu{
               display: none;
               top:1%;
               position: relative;     
           }
           .sub-menu ul{
               position: absolute;
           }
           .main ul li:hover .sub-menu{
               display: block;
               position: absolute;
               background-color: rgb(0, 45, 117);
               margin-top: 30px;
               margin-left: -8px;
           }
           .main ul li:hover .sub-menu ul{
               display: block;
               margin: 5px;
           }
          .main ul li:hover .sub-menu ul li{
              width:75px;
              padding: 5px;
              border-bottom: 1px white;
              background: transparent;
              transition: 0.4 ease;
              text-align: left;
              border-radius: 0px;  
          }
 .login-container {
    
    background-color: #ffffff;
     font-family: Arial, sans-serif;
    display: flex;
   
    height: 63vh;
    margin-top: 2%;
    margin-right: 100%;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    width: 385px;
    text-align: left;
    
}

h1 {
    margin-top: 5px;
    margin-bottom: 25px;
}

input[type="text"],

input[type="date"]

{
    width: 100%;
    padding: 7px;
    margin-bottom: 10px;
    border: 1px solid #ccc;
    border-radius: 3px;
}

button {
    background-color: black;
    color: #ffffff;
    border: none;
    padding: 10px 20px;
    border-radius: 3px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

button:hover {
    background-color: #0056b3;
}
        </style>
         <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
</head>
<body>
     <header>
           <div class="main">
               
              
               <ul>
    
     <li class="active"> <a href="home2.jsp"><i class='bx bxs-home'></i> Home</a> </li> 
      <li>  Education<i class='bx bx-caret-down'></i>
          <div class="sub-menu">
                <ul>
                   
                      <li>  <a href="unidet.jsp">university</a>
                        <li><a href="clgdet.jsp">college</a>
                        <li><a href="coudet.jsp">course</a>
                   
                </ul>
                
            </div>
           
        </li>
      <li>  <a href="rentals.jsp">Rental</a></li>
       <li> <a href="re.jsp">Real Estate</a></li> 
       <li> <a href="cinema.jsp">Cinema Halls </a></li> 
      <li>  <a href="uc.jsp">Used Cars</a></li>
      <li>  <a href="jb.jsp">Jobs</a></li>
       
        <li> View Details <i class='bx bx-caret-down'></i></a>
            <div class="sub-menu">
                <ul>
                   
                        <li>  <a href="adminvieweducation.jsp">Education</a>
                        <li><a href="adminRentalviewtabledisplaycon.jsp">Rental</a>
                        <li><a href="adminrealestateviewtabledisplaycon.jsp">RealEstate</a>
                        <li><a href="admincinemaviewtabledisplaycon.jsp">Cinema</a>
                         <li><a href="adminusedcarsviewtabledisplaycon.jsp">Cars</a>
                          <li><a href="adminjobsviewtabledisplaycon.jsp">Jobs</a> 
                              <li><a href="registerloginview.jsp">Registrations</a>
                </ul>
            </div>
        </li>
        <li> <a href="index.jsp">Logout</a></li>
       </ul>
      </div>
            </header><br><br>
            
            
            
    
      <div class="login-container"> 
            <form action="unidetcon.jsp"method="POST">
    <table>
    <center><h1 target="blank">University Details </h1></center>
   <table>
        <tr>
            <td>
        <label for="name">University id:</label>
         </td>
        <td>
           <input type="text" id="UniversityId" name="UniversityId" Required>
            </td>
        </tr>
            <tr>
        <td>
        <label for="name">University Name:</label>
         </td>
        <td>
        <input type="text" id="UniversityName" name="UniversityName" Required>
         </td>
        
        </tr>
        <tr>
            <td>
        <label for="name">University Location:</label>
         </td>
        <td>
        <input type="text" id="UniversityLocation" name="UniversityLocation" Required>
         </td>
         </tr>
         <tr>
             <td>
        
         <label for="name">University Address:</label>
          </td>
        <td>
            <input type="text" id="UniversityAddress" name="UniversityAddress" Required>
             </td>
         </tr>
         <tr>
             
             <td>
        
         <label for="name">Established Date:</label>
          </td>
        <td>
            <input type="date" id="EstablishedDate" name="EstablishedDate" Required>
             </td>
              </tr>
              <tr>
             <td>
        
         <label for="name">About University:</label>
          </td>
        <td>
            <input type="text"  id="AboutCollege" name="AboutCollege" Required>
             </td>
            </tr>
            <tr>
                <td>
        
         <label for="name">WEb Address of University:</label>
          </td>
       <td>
            <input type="text" id="WebaddressofUniversity" name="WebaddressofUniversity" Required>
         </td>
         </tr>
  
            </table><br>
       
         <center><button type="submit" value="Submit">Submit</button>&emsp;
        
         <button type="Reset" value="Cancel">Cancel</button></center>
         </div>
    </form>
  
</body>
</html>
