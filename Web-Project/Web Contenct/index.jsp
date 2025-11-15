<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
     pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title> index.jsp</title>
</head>
<body>
<% for(int i=1; i <= 6; i++){ %>

  <div align="center"> 
  <h1> <%=i %> = hello world</h1>
 
  </div> 
  <div align="left"> <h1> hello world</h1></div>

  <div align="right">
  <h1> hello world</h1>
  </div>
  <%} %>
</body>
</html>  