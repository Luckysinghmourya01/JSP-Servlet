<%@page import="com.rays.bean.UserBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<%
		UserBean userBean = (UserBean) session.getAttribute("user");
	%>
	<%
		if (userBean != null) {
	%>
	<h3><%="hi, " + userBean.getFirstName()%></h3>
	<%
		} else {
	%>
	<h3>hii, guest</h3>

	<%
		}
	%>

	<%
		if (userBean != null) {
	%>
	<a href="Loginctl?operation=logout">Logout</a>||
	<a href="UserListctl">UserList</a>||
	<a href="Userctl">AddUser</a>||
	<%
		} else {
	%>
	<a href="Loginctl">login</a>|

	<a href="UserRegisterationViewctl">SignUp</a>||
	<%
		}
	%>

	<a href="Welcomectl">Welcome</a>||
	<hr>
</body>
</html>