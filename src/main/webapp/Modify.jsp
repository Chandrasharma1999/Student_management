<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update details</title>
<style>
body{
font-family:sans-serif;
background-color: #f4f4f4;
display:flex;
justify-content: center;
align-items: center;
font-size: medium;
}
.box{
background-color:white;
padding: 20px;
border-radius: 8px;
box-shadow: 0px 0px 10px 10px rgba(0,0,0,0.1);
min-width: 60vw;
max-width: 100vw;
overflow-wrap:anywhere;
}
.Update{
font-size:x-large;
background:#999dbe;
color:white;
padding: 10px;
text-align: center;
border-radius:5px;
border: 1px,#ccc;	
border-style:groove;
box-shadow: 0px 0px 10px 10px rgba(0,0,0,0.1);
}
.link{
text-align: right;
padding: 10px;
background: #999dbe;
border: #ccc;
border-radius: 4px;
margin-bottom: 15px;
}
.reg_no{
float:left;
color: white;
}
#a{
color: white;
padding-left: 10px;
}

#input{
border: 1px,solid,#ccc;
border-radius: 6px;
padding: 8px;
margin-top:6px;
margin-bottom:10px;
width: 60vw;
background-color: #e8e5e5; 
}
table{
width: 100%;
}

select{
width: 100%;
border: 1px,solid,#ccc;
border-radius: 6px;
padding: 8px;
background-color: #e8e5e5;
margin-bottom:10px;
}
.Modify{
text-align: center;
margin: 10px;
}
#Modify{
width:30%;
color:white;
background-color: #007bff;
font-size: 18px;
border: none;
cursor:pointer;
padding:7px;
border-radius:6px;
margin-top: 10px;
}
#Modify:hover {
background: #0056b3;	
}

</style> 
</head>
<body>
<form action="update" method="post">

<div class="box">
${sms}
<p class="Update">Update your Details</p>

<div class="link">

<div class="reg_no">User Id:-- ${User_id}<input type="hidden" name="User_id" value="${User_id}"></div>

<a href="Profile.jsp" id="a" >Profile</a>
<a href="Modify.jsp" id="a" >Modify</a>
<a href="About_US.jsp" id="a">About US</a>

</div>

<label>User Name:- </label><div><input type="text" name="Name" id="input"  value="${Name}" required placeholder="Name"></div>

<label>Gmail ID:- </label><div><input type="email" name="Gmail" id="input" value="${Gmail_id}" required placeholder="xyz@gmail.com"></div>

<label>Phone number:- </label><div><input type="number" name="Phone number" id="input" value="${Phone_no}" required placeholder="Phone number"></div>

<hr>
<table class="gender">
<p>Gender:- </p> 
 <tr><td class="male">Male <input type="Radio" name="Gender" value="Male" required></td>
<td class="female">Female <input type="Radio" name="Gender" value="Female" required></td></tr>
</table><hr>

<table class="language">
<p>Preferred Language:- </p> 
<tr><td><input type="checkbox" name="Language" value="Java">Java</td>
<td><input type="checkbox" name="Language" value="Python">Python</td>
<td><input type="checkbox" name="Language" value="C++">C++</td>
<td><input type="checkbox" name="Language" value="PHP">PHP</td>
<td><input type="checkbox" name="Language" value="Non of them">Non of Them</td></tr>
</table><hr>


<p>Higher Education:- </p> 

<select name="Higher_Education">
<option value="${Education}">${Education}</option>
<option value="12th Passed">12th Passed</option>
<option value="Graduate Passed">Graduate Passed</option>
<option value="Post Graduate Passed">Post Graduate Passed</option>
<option value="Other">Other</option>
</select>
<hr>
<div class="Modify">
<input type="submit" value="Update Details" id="Modify"></div>


</div>
</form>
</body>
</html>