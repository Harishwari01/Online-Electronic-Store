<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Home</title>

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
	background: linear-gradient(135deg, #f0fdf4, #dcfce7);
	color: #14532d;
}

.card {
	width: min(520px, 94%);
	padding: 38px;
	background: white;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(20, 83, 45, 0.18);
	text-align: center;
}

h1 {
	margin: 0;
	font-size: 29px;
	color: #14532d;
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
	background: #16a34a;
	color: white;
	text-decoration: none;
	font-size: 17px;
	font-weight: bold;
}

.actions a:hover {
	background: #15803d;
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
	AdminBean bean = (AdminBean) session.getAttribute("bean");
	%>

	<div class="card">
		<h1>
			Welcome, <%=bean.getaFName()%> <%=bean.getaLname()%>
		</h1>

		<p class="subtitle">
			Manage the products in your electronic store.
		</p>

		<div class="actions">
			<a href="AddProduct.html">Add Product</a>
			<a href="view1">View Products</a>
			<a class="logout" href="logout">Logout</a>
		</div>
	</div>
</body>
</html>