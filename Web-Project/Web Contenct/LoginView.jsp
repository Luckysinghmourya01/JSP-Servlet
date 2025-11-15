<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%@ include file="Header.jsp"%>

	<%
		String sucessmsg = (String) request.getAttribute("sucessMsg");
		String errormsg = (String) request.getAttribute("errorMsg");
	%>
	<div align="center">
		<%
			if (sucessmsg != null) {
		%>
		<h3 style="color: green"><%=sucessmsg%></h3>
		<%
			}
		%>
		<%
			if (errormsg != null) {
		%>
		<h3 Style="color: red"><%=errormsg%>
			<%
				}
			%>
		
	</div>

	<div align="center">
		<h1>Login</h1>

		<form action="Loginctl" method="post">
			<table>
				<tr>
					<th>Login</th>
					<td><input type="email" name="login" value=""
						placeholder="enter login"></td>
				</tr>
				<tr>
					<th>Password</th>
					<td><input type="password" name="password" value=""
						placeholder="password"></td>
				</tr>
				<tr>
					<th>
					<td><input type="submit" name="operation" value="signIn"></td>
					</th>
				</tr>
			</table>
		</form>
	</div>
	<%@ include file="Footer.jsp"%>
</body>
</html>