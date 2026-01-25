<%-- 
    Document   : cinema
    Created on : Apr 21, 2024, 2:53:45 PM
    Author     : arana
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>


<html>
<head>
   
      <title> Cinema Halls </title>
        <style> 
               
              
           
            body{
                  background-image:url("image/cinema.jpg");
                
                   height: 120vh;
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
              color: white;
          }
          ul li a{
              text-decoration: none;
              color: white;
              padding: 5px 20px;
              border: 4px solid transparent;
              transition: 0.5 ease;
          }
          ul li a:hover{
              background-color:white;
              color: black;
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
   
    height: 70vh;
    margin-top: 0%;
   
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    width: 350px;
    text-align: left;
    

h1 {
    margin-top: 1px;
    margin-bottom: 2px;
}

input[type="text"],
input[type="int"],
input[type="tel"],
input[type="date"],
input[type="time"]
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
    
     <center><header>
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
            </header></center><br><br>
    
            
            
               <center><div class="login-container">
    <form action="cinemacon.jsp"method="POST">
   <center><h1 target="blank">Cinema Halls</h1></center><br>
   
         <table>
        <tr>
            <td>
        <label for="name">Theater Name:</label>
         </td>
        <td>
           <input type="text" name="Theatrename" Required>
            </td>
        
            <tr>
        <td>
        <label for="owners"> Name of the movie:</label>
         </td>
        <td>
        <input type="text"  name="Nameofthemovie" Required>
         </td>
       <tr>
           <td>
          <label for="owners"> Duration of the movie:</label>
         </td>
        <td>
        <input type="time"  name="Duration" Required>
         </td>
         </tr>
         
           
         <tr>
             <td>
        
         <label for="Mileage">Price if the ticket:</label>
          </td>
        <td>
            <input type="text"  name="Priceofticket" Required>
             </td>
        <td>
            <tr>
                <td>
        
         <label for="Fuel">Location of the theater:</label>
          </td>
        <td>
          <input type="text" name="Location" Required>
           </td>
        <td>
        <tr>
            <td>
         <label for="Top speed">Parking Availability:</label>
          </td>
        <td>
           <input type="text"  name="Parkingavailability" Required>
            </td>
        <td>
           <tr>
               <td>
           <label for="Kilometers">Seating Capacity:</label>
            </td>
        <td>
           <input type="text"  name="Seatingcapacity" Required>
  </td>
        <td>
            <tr>
                <td>
           <label for="Services">City:</label>
            </td>
        <td>
           <input type="text"  name="City" Required>
            </td>
        <td>
            <tr>
               <td>
                     
           <label for="Contact Number">Contact Number:</label>
          </td>
           <td> 
          <input type="tel" id="phone" name="Contactnumber" placeholder="Enter 10-digit phone number"  maxlength="13" Required>
           </td>
          
        </tr>
           
           </table><br>
        <center> <button type="submit">submit</button>&emsp;
                 <button type="reset" >Cancel</button>
    </form>
                       </div></center>
</body>
</html>