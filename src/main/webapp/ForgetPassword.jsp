<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>forget password</title>
<style>
body{
background-color: azure;
font-family: sans-serif;
display: flex;
justify-content: center;
align-items: center;
box-sizing: border-box;
}
.box{
background-color: white;
border-radius: 8px;
padding: 10px;
box-shadow: 0px 0px 10px 10px rgba(0,0,0,0.1);
overflow-wrap:anywhere;
}
.gorgetsms1{
text-align: center;
color: red;
font-family: monospace;
}
p{
text-align: center;
font-size: x-large;
font-weight: bold;
padding:10px;
background: #6db8db;
border-radius: 6px;
box-shadow: 0px 0px 10px 3px rgba(0,0,0,0.1);
}
#input{
width: 97.50%;
border: 1px solid #ccc;
border-radius: 6px;
padding-bottom: 6px;
padding-top: 6px;
background: #f8fafa;
margin-top: 4px;
margin-bottom: 10px;
}
label{
}
#submit{
width: 100%;
border: 1px solid #ccc;
border-radius: 6px;
padding-bottom: 7px;
padding-top: 7px;
background: #f8fafa;
margin-top: 6px;
margin-bottom: 10px;
background: #007bff;
cursor: pointer;
font-size: medium;
}
#submit:hover {
	background: #0056b3;
	color: white;
}
a:hover {
	color: #0056b3;
	font-weight:bold; 
}
</style>
</head>
<body>
<div class="box">
<form action="forgot" method="post">
<div class="gorgetsms1">${msg}</div>
<p>Forgot Password?</p><hr>
<label>Gmail Id</label><div><input type="email" name="Gmail_id" id="input" required placeholder="abc@gmail.com"></div>
<label>Phone Number</label><div><input type="number" name="Phone_no" id="input" required placeholder="Phone number"></div>
<label>New Password</label><div><input type="password" name="Newpass" id="input" required placeholder="**********"></div>
<label>Conformed Password</label><div><input type="password" name="Conpass" id="input" required placeholder="**********"></div>
<div><input type="submit" value="Change Password" id="submit"></div>
<div>
If you have changed your Password <a href="LoginForm.jsp">Login</a></div>

</form>
</div>
</body>
</html>