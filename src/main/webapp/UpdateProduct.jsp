<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Updated</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	min-height: 100vh;
	font-family: Arial, sans-serif;
	background: #f0fdf4;
	color: #14532d;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 30px 15px;
}

.card {
	width: min(850px, 100%);
	background: white;
	border-radius: 16px;
	box-shadow: 0 12px 30px rgba(20, 83, 45, 0.18);
	padding: 32px;
	text-align: center;
}

h1 {
	font-size: 28px;
	margin: 0 0 12px;
}

p {
	font-size: 17px;
	margin: 8px 0 24px;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin: 20px 0 28px;
	font-size: 16px;
}

th, td {
	padding: 13px 10px;
	border: 1px solid #bbf7d0;
	text-align: center;
}

th {
	background: #16a34a;
	color: white;
	font-size: 15px;
}

td {
	color: #14532d;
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
	background: #16a34a;
	color: white;
	text-decoration: none;
	font-weight: bold;
	font-size: 15px;
}

.actions a:hover {
	background: #15803d;
}
</style>
</head>

<body>
	<%
	AdminBean abean = (AdminBean) session.getAttribute("bean");
	ProductBean pb = (ProductBean) request.getAttribute("UPbean");
	%>

	<div class="card">
		<h1>Product Updated Successfully</h1>

		<p>
			Hello <%=abean.getaFName()%> <%=abean.getaLname()%>,
			here are the updated product details.
		</p>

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
				<td><%=pb.getPrice()%></td>
				<td><%=pb.getpQuantity()%></td>
			</tr>
		</table>

		<div class="actions">
			<a href="AddProduct.html">Add Product</a>
			<a href="view1">View Products</a>
			<a href="logout">Logout</a>
		</div>
	</div>
</body>
</html>