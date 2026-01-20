<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    	<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Here</title>
<style>
body{
font-family:sans-serif;
background-color: #f4f4f4;
display:flex;
justify-content: center;
align-items: center;
}
.box{
background-color:white;
padding: 20px;
border-radius: 8px;
box-shadow: 0px 0px 10px 10px rgba(0,0,0,0.1);
}
.box,table,tr,hr{
width: 600px;
}
p{
font-weight: bold;
}
.box h2{
font-weight: bold;
color:#0056b3;
text-align: center;
}
.x{
width: 10%;
font-weight: bold;
}
.y{
width: 40%;
}
#a{
border: 1px,solid,#ccc;
border-radius: 6px;
width:95%;
padding: 5px;

}
select{
width: 100%;
border: 1px,solid,#ccc;
border-radius: 6px;
padding: 5px;
}

textarea{
border-radius: 5px;
}
.smt{
width: 50%;
text-align: center;
}
#submit{
width:100%;
color:white;
background-color: #007bff;
font-size: 18px;
border: none;
cursor:pointer;
padding:5px;
border-radius:6px;
}
#submit:hover {
background: #0056b3;	
}
a:hover {
	color: #0056b3;
	font-weight: bold;
}

</style> 
</head>
<body>
<form action="register" method="post">
<div class="box">
${massege}
<h2>Fill the registration form</h2><hr>
<table class="a">

<tr><td class="x">Name:- </td><td class="y"><input type="text" name="Name" id="a" required placeholder="Name"></td>

<td class="x">Gmail:- </td><td class="y"><input type="email" name="Gmail" id="a" required placeholder="xyz@gmail.com"></td></tr>

<tr><td class="x">Phone number:- </td><td class="y"><input type="number" name="Phone number" id="a" required placeholder="Phone number"></td>	

<td class="x">Password:- </td><td class="y"><input type="password" name="Password" id="a" required placeholder="Password..."></td></tr>
</table><hr>

<table class="b">
<p>Gender:- </p> 
 <tr><td>Male <input type="Radio" name="Gender" value="Male"></td>
<td>Female <input type="Radio" name="Gender" value="Female"></td></tr>
</table><hr>

<table class="c">
<p>Preferred Language:- </p> 
<tr><td><input type="checkbox" name="Language" value="Java">Java</td>
<td><input type="checkbox" name="Language" value="Python">Python</td>
<td><input type="checkbox" name="Language" value="C++">C++</td>
<td><input type="checkbox" name="Language" value="PHP">PHP</td>
<td><input type="checkbox" name="Language" value="Non of them">Non of Them</td></tr>
</table><hr>

<table class="d">
<p>Higher Education:- </p> 
<tr><td>
<select name="Higher_Education">
<option value="Not Fill">Select the Higher Education:--</option>
<option value="12th Passed">12th Passed</option>
<option value="Graduate Passed">Graduate Passed</option>
<option value="Post Graduate Passed">Post Graduate Passed</option>
<option value="Other">Other</option>
</select></td></tr>
</table><hr>

<table class="e">
<p>Tell us more about yourself:- </p> 
<tr><td >
<textarea rows="2" cols="50" name="Comment">....</textarea></td></tr>
</table><hr>

<table class="f">
<tr><td class="smt"><input type="submit" value="Submit Details" id="submit"></td>
<td class="smt">If you have registered!<a href="LoginForm.jsp"> Login here</a></td></tr>
</table>
</div>
</form>
</body>
</html>