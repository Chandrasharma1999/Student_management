<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login page</title>
<style>
body{
background-color: azure;
font-family: sans-serif;
display: flex;
justify-content: center;
align-items: center;
}
.box{
background-color: white;
border-radius: 8px;
padding: 10px;
box-shadow: 0px 0px 10px 10px rgba(0,0,0,0.1);
}
.sms{
color: red;
text-align: center;	
font-family: monospace;
}
.box p{
font-size: 25px;
font-weight: bold;
text-align: center;
}
label{
font-weight: bold;
}
.inner{
width: 100%;
margin-bottom: 12px;
margin-top: 5px;

}
#a{
width: 98%;
border: 1px,solid,#ccc;
border-radius: 5px;
background: aliceblue;
padding: 4px;
margin-top: 4px;
}
#smt{
font-size:15px;
color:white;
width: 100%;
border-radius: 5px;
background: #007bff;
padding: 5px;
margin-top: 4px;
cursor: pointer;
}
#smt:hover {
	background: #0056b3;
}
#forgot{
text-align: right;
}
a:hover {
	color: #0056b3;
	font-weight: bold;
}

</style>
</head>
<body>

<div class="box">
<div class="sms">${msgs}</div>
<p>Login Here</p><hr>

<form action="login" method="post">
<div class="inner">
<label>Gmail:- </label><input type="email" name="Gmail" id="a" required placeholder="xyz@gmail.com">
</div>
<div class="inner">
<label>Password:-</label> <input type="password" name="Password" id="a" required placeholder="Passsword...">
</div>
<div id="forgot"><a href="ForgetPassword.jsp">forgot password?</a></div>
<div class="inner">
<input type="submit" value="Login Here" id="smt">
</div>
<div class="inner">
If you are not registered ?  <a href="RegisterForm.jsp" >Register Here</a>
</div>


</form>
</div>
</body>
</html>