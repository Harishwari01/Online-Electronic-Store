<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Deleted</title>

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
	padding: 30px 15px;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #fff7ed, #ffedd5);
	color: #9a3412;
}

.card {
	width: min(850px, 96%);
	padding: 34px;
	background: white;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(154, 52, 18, 0.18);
	text-align: center;
}

.icon {
	width: 56px;
	height: 56px;
	margin: 0 auto 16px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 50%;
	background: #ffedd5;
	color: #ea580c;
	font-size: 29px;
	font-weight: bold;
}

h1 {
	margin: 0;
	font-size: 28px;
	color: #9a3412;
}

.subtitle {
	margin: 10px 0 25px;
	font-size: 16px;
	color: #64748b;
}

.table-container {
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin: 10px 0 28px;
	font-size: 16px;
}

th, td {
	padding: 13px 10px;
	border: 1px solid #fed7aa;
	text-align: center;
	white-space: nowrap;
}

th {
	background: #ea580c;
	color: white;
	font-size: 15px;
}

td {
	color: #7c2d12;
}

.actions {
	display: flex;
	justify-content: center;
	flex-wrap: wrap;
	gap: 12px;
}

.actions a {
	display: inline-block;
	padding: 11px 18px;
	border-radius: 7px;
	background: #ea580c;
	color: white;
	text-decoration: none;
	font-size: 15px;
	font-weight: bold;
}

.actions a:hover {
	background: #c2410c;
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
	AdminBean abean = (AdminBean) session.getAttribute("bean");
	ProductBean pb = (ProductBean) request.getAttribute("DPbean");
	%>

	<div class="card">
		<div class="icon">✓</div>

		<h1>Product Deleted Successfully</h1>

		<p class="subtitle">
			Hello, <%=abean.getaFName()%> <%=abean.getaLname()%>.
			The following product was deleted.
		</p>

		<div class="table-container">
			<table>
				<tr>
					<th>Product Code</th>
					<th>Product Name</th>
					<th>Company</th>
					<th>Price</th>
					<th>Quantity</th>
				</tr>

				<tr>
					<td><%=pb.getpCode()%></td>
					<td><%=pb.getpName()%></td>
					<td><%=pb.getPCompany()%></td>
					<td>₹ <%=pb.getPrice()%></td>
					<td><%=pb.getpQuantity()%></td>
				</tr>
			</table>
		</div>

		<div class="actions">
			<a href="AddProduct.html">Add Product</a>
			<a href="view1">View Products</a>
			<a class="logout" href="logout">Logout</a>
		</div>
	</div>
</body>
</html>