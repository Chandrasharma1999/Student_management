<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home page</title>
<style>
body{
background-color: azure;
font-family: sans-serif;
display: flex;
justify-content: center;
align-items: center;
box-sizing: border-box;
}
.big{
min-width: 70vw;
max-width: 100vw;
background:white;
color:gray;
box-shadow: 0px 0px 10px 10px rgba(0,0,0,0.2);
border-radius: 8px;
border: white;
padding: 10px;
overflow-wrap:anywhere;
}
.inf{
text-align: center;
color: green;
font-family: monospace;
}
.info{
text-align: center;
color: red;
font-family: monospace;
}
#part_image{
 margin-top: 10px;
 padding: 5px;
 border: 1px solid #ccc;
 border-radius: 5px;
 cursor: pointer;
 width: 30%;
 max-width: 100vw;          
}
.Welcome{
font-size:x-large;
background:#999dbe;
color:white;
padding: 10px;
text-align: center;
border-radius:5px;
border: 1px,#ccc;	
border-style:groove;
box-shadow: 0px 0px 10px 3px rgba(0,0,0,0.1);
}
.link{
text-align: right;
padding: 10px;
background: #999dbe;
border: #ccc;
border-radius: 4px;
}
.reg_no{
float:left;
color: white;
}
#a{
color: white;
padding-left: 10px;
}

table,tr{
width:100%;
}
table{
margin-bottom: 10px;
margin-top: 10px;
}
#lgt{
width:100%;
}
#user{
color: navy;
width: 30%;
}
#users{
width: 70%;
}
#user,#users{
padding: 10px;
background: #e5e7eb;
border-radius: 4px;
border: 1px,groove,#ccc;
}
#lgt{
background: #007bff;
text-align: center;
border-radius: 4px;
font-size: 20px;
font-weight: bold;
padding: 8px;
border: 1px,solid,#ccc;
cursor: pointer;
}
#logout{
color: white;

}
#lgt:hover {
	background: #0056b3;	
}
#a:hover{
color: #e45d5d9a;}
.Date{
text-align: right;
font-size: x-small;
padding-right: 7px;
}
</style>

</head>
<body>

<div class="big">

<form action="Update_image" method="post" enctype="multipart/form-data">

<div class="part_image">
<div class="inf">${inf}</div>
<div class="info">${info}</div>
<img src="View_image?id=1" width="200" height="200" alt="User Image">
<div>
<input type="hidden" name="User_id" value="${User_id}">
<input type="file" name="Image" id="file"  required accept="image/*">
<input type="submit" value="Upload image" id="submit_image">
</div>

</div>




<p class="Welcome">Welcome:- <label> ${Name}</label></p><hr>
<div class="link">
<div class="reg_no">User Id:-- ${User_id}</div>
<a href="Profile.jsp" id="a">Profile</a>
<a href="Modify.jsp" id="a">Modify</a>
<a href="About_US.jsp" id="a">About US</a>
</div>

<div class="container">
<table>

     <tr>

     <td id="user"> User Name:-- </td><td id="users"> ${Name}</td></tr>
     
     <tr>
     <td id="user"> Phone Number:-- </td><td id="users">${Phone_no}</td></tr>
   
     <tr>
     <td id="user"> Gmail ID:-- </td><td id="users">${Gmail_id}</td></tr>
     
     <tr>
     <td id="user"> Gender:-- </td><td id="users">${Gender}</td></tr>
     
     <tr>
     <td id="user"> Preffered Languages:-- </td><td id="users">${Language}</td></tr>
     
     <tr>
     <td id="user"> Education:-- </td><td id="users">${Education}</td></tr>
     
     <tr>
     <td id="user"> Comment here:-- </td><td id="users">${Comment}</td></tr>
     
      <tr><td colspan="2" id="lgt"><a href="Logout" id="logout">Logout</a> </td><td> </td><tr>
     

</table>
 </div>
 
 <div class="Date"><u>${Date}</u></div>
<% int time = session.getMaxInactiveInterval(); %> 
</form> 
</div>

</body>
</html>
