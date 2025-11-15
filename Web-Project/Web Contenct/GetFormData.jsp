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
String firstName = request.getParameter("firstName");
String lastName = request.getParameter("lastName");
String login = request.getParameter("login");
String password  = request.getParameter("password");
String dob = request.getParameter("dob");

%>
<h2><%= firstName%><%=lastName %></h2>
<h2><%=lastName %></h2>
<h2><%= login %></h2>
<h2><%=password %></h2>
<h2><%= dob %></h2>

</body>
</html>