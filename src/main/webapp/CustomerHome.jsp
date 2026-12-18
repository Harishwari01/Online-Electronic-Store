<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Home</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 25px 15px;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #eff6ff, #dbeafe);
	color: #172554;
}

.card {
	width: min(520px, 94%);
	background: #ffffff;
	padding: 38px;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(30, 58, 138, 0.18);
	text-align: center;
}

h1 {
	margin: 0;
	font-size: 30px;
	color: #172554;
}

.subtitle {
	margin: 12px 0 30px;
	font-size: 16px;
	color: #475569;
}

.actions {
	display: grid;
	gap: 14px;
}

.actions a {
	display: block;
	padding: 14px;
	border-radius: 8px;
	background: #2563eb;
	color: white;
	text-decoration: none;
	font-size: 17px;
	font-weight: bold;
	transition: 0.2s;
}

.actions a:hover {
	background: #1d4ed8;
	transform: translateY(-2px);
}

.actions .logout {
	background: #dc2626;
}

.actions .logout:hover {
	background: #b91c1c;
}
</style>
</head>

<body>
	<%
	CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
	%>

	<div class="card">
		<h1>
			Welcome, <%=cbean.getcFName()%> <%=cbean.getcLName()%>
		</h1>

		<p class="subtitle">
			Explore available products and manage your session.
		</p>

		<div class="actions">
			<a href="View2">View Products</a>
			<a class="logout" href="logout">Logout</a>
		</div>
	</div>
</body>
</html>