<%@page import="com.pack1.CustomerBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buy Product</title>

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
	background: linear-gradient(135deg, #eff6ff, #dbeafe);
	color: #172554;
}

.card {
	width: min(650px, 94%);
	background: white;
	padding: 34px;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(30, 58, 138, 0.18);
}

h1 {
	margin: 0;
	text-align: center;
	font-size: 27px;
	color: #172554;
}

.subtitle {
	margin: 10px 0 28px;
	text-align: center;
	color: #475569;
	font-size: 16px;
}

.product-details {
	border: 1px solid #bfdbfe;
	border-radius: 10px;
	overflow: hidden;
	margin-bottom: 24px;
}

.row {
	display: grid;
	grid-template-columns: 1fr 1.3fr;
	border-bottom: 1px solid #bfdbfe;
}

.row:last-child {
	border-bottom: none;
}

.label {
	padding: 13px;
	background: #eff6ff;
	font-weight: bold;
	color: #1e3a8a;
}

.value {
	padding: 13px;
	color: #334155;
}

.form-group {
	margin-bottom: 20px;
}

.form-group label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
	font-size: 16px;
	color: #172554;
}

input[type="number"] {
	width: 100%;
	padding: 12px;
	border: 1px solid #93c5fd;
	border-radius: 7px;
	font-size: 16px;
	outline: none;
}

input[type="number"]:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
}

input[type="submit"] {
	width: 100%;
	padding: 13px;
	border: 0;
	border-radius: 7px;
	background: #2563eb;
	color: white;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
}

input[type="submit"]:hover {
	background: #1d4ed8;
}

.message {
	margin: 18px 0 0;
	padding: 11px;
	border-radius: 7px;
	background: #fef2f2;
	color: #b91c1c;
	text-align: center;
	font-weight: bold;
}
</style>
</head>

<body>
	<%
	ProductBean pbean = (ProductBean) request.getAttribute("Product");
	CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
	String msg = (String) request.getAttribute("msg");
	%>

	<div class="card">
		<h1>Buy Product</h1>

		<p class="subtitle">
			Hello, <%=cbean.getcFName()%> <%=cbean.getcLName()%>.
			Enter the quantity you want to purchase.
		</p>

		<div class="product-details">
			<div class="row">
				<div class="label">Product Code</div>
				<div class="value"><%=pbean.getpCode()%></div>
			</div>

			<div class="row">
				<div class="label">Product Name</div>
				<div class="value"><%=pbean.getpName()%></div>
			</div>

			<div class="row">
				<div class="label">Company</div>
				<div class="value"><%=pbean.getPCompany()%></div>
			</div>

			<div class="row">
				<div class="label">Price</div>
				<div class="value">₹ <%=pbean.getPrice()%></div>
			</div>

			<div class="row">
				<div class="label">Available Quantity</div>
				<div class="value"><%=pbean.getpQuantity()%></div>
			</div>
		</div>

		<form action="PurchaseUpdateServlet" method="post">
			<div class="form-group">
				<label>Required Quantity</label>
				<input type="number" name="reqQuantity" min="1" required>
			</div>

			<input type="hidden" name="pcode" value="<%=pbean.getpCode()%>">

			<input type="submit" value="Buy Now">
		</form>

		<%
		if (msg != null) {
		%>
		<div class="message"><%=msg%></div>
		<%
		}
		%>
	</div>
</body>
</html>