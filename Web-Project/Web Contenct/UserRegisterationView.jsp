<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<div align="center">
		<h1>User Registeration</h1>
		<form action="UserRegisterationViewctl" method="post">
			<table>
				<tr>
					<th>First Name</th>
					<td><input type="text" name="firstName" value=""
						placeholder="enter your name"></td>
				</tr>
				<tr>
					<th>Last Name</th>
					<td><input type="text" name="lastName" value=""
						placeholder="enter lastname"></td>
				</tr>
				<tr>
					<th>login</th>
					<td><input type="email" name="login" value=""
						placeholder="login id"></td>
				</tr>
				<tr>
					<th>password</th>
					<td><input type="password" name="password" value=""
						placeholder="password"></td>
				</tr>
				<tr>
					<th>Dob</th>
					<td><input type="date" name="dob" value=""
						placeholder="enter dob"></td>
				</tr>
				<tr>
					<th></th>
					<td><input type="submit" name="operation" value="submit"></td>
				</tr>
			</table>
		</form>
	</div>
	<%@include file="Footer.jsp"%>
</body>
</html>