<%@page import="com.rays.bean.UserBean"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Iterator"%>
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
		List list = (List) request.getAttribute("list");
		String sucessMsg = (String) request.getAttribute("sucessMsg");
		String errorMsg = (String) request.getAttribute("errorMsg");
		int pageNo = (int) request.getAttribute("pageNo");
	%>
	<%@include file="Header.jsp"%>

	<div align="center">
		<h1>User List</h1>

		<%
			if (sucessMsg != null) {
		%>
		<h3 style="color: green"><%=sucessMsg%></h3>
		<%
			}
		%>

		<%
			if (errorMsg != null) {
		%>
		<h3 style="color: red"><%=errorMsg%></h3>
		<%
			}
		%>


		<form action="UserListctl" method="post">

			<table>
				<tr>
					<th>FirstName</th>
					<td><input type="text" name="firstName" value=""
						placeholder="enter your first name"></td>

					<th>LastName</th>
					<td><input type="text" name="lastName" value=""
						placeholder="enter last name"></td>
					<td><input type="submit" name="operation" value="search"></td>
				</tr>


				<table border="1pix" width="100%">
					<tr style="background-color: #E7D023">
						<th>Delete</th>
						<th>S.no</th>
						<th>FirstName</th>
						<th>LastName</th>
						<th>Login</th>
						<th>DOB</th>
						<th>Edit</th>
					</tr>

					<%
						Iterator<UserBean> it = list.iterator();
						while (it.hasNext()) {
							UserBean bean = it.next();
					%>
					<tr align="center" style="background-color: #20F8FF">
						<td><input type="checkbox" name="ids"
							value="<%=bean.getId()%>"></td>
						<td><%=bean.getId()%></td>
						<td><%=bean.getFirstName()%></td>
						<td><%=bean.getLastName()%></td>
						<td><%=bean.getLogin()%></td>
						<td><%=bean.getDob()%></td>
						<td><a href="Userctl?id=<%=bean.getId()%>">Edit</a></td>
					</tr>
					<%
						}
					%>

				</table>
				<br>
				<table width="100%">
 <tr>
					<td><input type="submit" name="operation"
						<%=pageNo == 1 ? "disabled" : ""%> value="previous"></td>
					<td align="center"><input type="submit" name="operation"
						value="delete"></td>
					<td align="right"><input type="submit"
					 name="operation"
						<%=list.size() < 5 ? "disabled" : ""%> value="Next"></td>
</tr>
				</table>
				<input type="hidden" name="pageNo" value="<%=pageNo%>">
				</form>
				</div>
				<%@include file="Footer.jsp"%>
</body>
</html>