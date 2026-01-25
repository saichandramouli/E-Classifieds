<%-- 
    Document   : uc
    Created on : Apr 21, 2024, 3:07:30 PM
    Author     : arana
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>


<html>
<head>
   
     <title> Used Cars </title>
       <style> 
               
            body{
                  background-image:url("image/car.jpg");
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
   
    height: 68vh;
    margin-top: 0%;
    margin-right: 60%;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    width: 330px;
    text-align: left;
    
}

h1 {
    margin-top: 0px;
    margin-bottom: 0px;
}

input[type="text"],
input[type="int"],
input[type="tel"],
input[type="date"]
{
    width: 100%;
    padding: 8px;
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
<script type="text/javascript">
            function validate()
            {
                var Companyname=document.form.Companyname.value;
                var Ownersname=document.form.Ownersname.value;
                 var Color=document.form.Color.value;
                  var Mileage=document.form.Mileage.value;
                   var Fueltype=document.form.Fueltype.value;
                    var Topspeed=document.form.Topspeed.value;
                     var Kilometersdriven=document.form.Kilometersdriven.value;
                     var Servicesdone=document.form.Servicesdone.value;
                      var Contactnumber=document.form.Contactnumber.value;
                       
               
                
                if(Companyname==0)
                    
                    {
                        alert("please enter Company name");
                        document.form.Companyname.focus();
                        return false;
                    }
                    if(Ownersname==0)
                        {  
                        alert("please enter Owners name");
                        document.form.Ownersname.focus();
                        return false;
                        }
                    if(Color==0)
                        {  
                        alert("please enter Color");
                        document.form.Color.focus();
                        return false;
                        }
                    if(Mileage==0)
                        {  
                        alert("please enter Mileage");
                        document.form.Mileage.focus();
                        return false;
                        }
                    if(Fueltype==0)
                        {  
                        alert("please enter Fuel type");
                        document.form.Fueltype.focus();
                        return false;
                        }
                    if(Topspeed==0)
                        {  
                        alert("please enter Top speed");
                        document.form.Topspeed.focus();
                        return false;
                        }
                   if(Kilometersdriven==0)
                        {  
                        alert("please enter Kilometers Driven");
                        document.form.Kilometersdriven.focus();
                        return false;
                        }
                        if(Servicesdone==0)
                        {  
                        alert("please enter Services Done");
                        document.form.Servicesdone.focus();
                        return false;
                        }
                        if(Contactnumber==0)
                        {  
                        alert("please enter Contact");
                        document.form.Contactnumber.focus();
                        return false;
                        }
                        
            }
            
            
        </script>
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
            </header></center><br>
    
    
    
    
    
    
      <center><div class="login-container">
                  <form action="uccon.jsp" method="POST" onsubmit="return validate()" name="form">
   
   <center><h1 target="blank"> Cars </h1></center><br>
 <table>
        <tr>
            <td>
        <label for="name">Company Name:</label>
         </td>
        <td>
           <input type="text" name="Companyname" Required>
            </td>
        <td>
            <tr>
        <td>
        <label for="owners">owner's Name:</label>
         </td>
        <td>
        <input type="text" name="Ownersname" Required>
         </td>
        <td>
        
        <tr>
            <td>
        <label for="color">Color:</label>
         </td>
        <td>
        <input type="text" name="Color" Color Required>
         </td>
         <tr>
             <td>
        
         <label for="Mileage">Mileage:</label>
          </td>
        <td>
            <input type="text" name="Mileage" Required>
             </td>
        <td>
            <tr>
                <td>
        
         <label for="Fuel">Fuel type:</label>
          </td>
        <td>
          <input type="text" name="Fueltype" Required>
           </td>
        <td>
        <tr>
            <td>
         <label for="Top speed">Top speed:</label>
          </td>
        <td>
           <input type="text" name="Topspeed" Required>
            </td>
        <td>
           <tr>
               <td>
           <label for="Kilometers">Kilometers Driven:</label>
            </td>
        <td>
           <input type="text" name="Kilometersdriven" Required>
  </td>
        <td>
            <tr>
                <td>
           <label for="Services">Services Done:</label>
            </td>
        <td>
                <input type="text" name="Servicesdone" Required>
 
            </td>
        </tr>
          
           <tr>
               <td>
                     
           <label for="Contact Number">Contact Number:</label>
          </td>
           <td> 
          <input type="tel" id="phone" name="Contactnumber" placeholder="Enter 10-digit phone number"  maxlength="13" Required>
           </td>
          
        </tr>
          
            </table>
        
        <center> <button type="submit">submit</button>&emsp;
                 <button type="reset" >Cancel</button></center>
    </form>
   </div>
</body>
</html>