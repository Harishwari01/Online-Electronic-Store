<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>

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
	background: #f0fdf4;
	color: #14532d;
}

.card {
	width: min(1150px, 96%);
	background: #ffffff;
	padding: 38px 48px;
	border-radius: 16px;
	box-shadow: 0 14px 35px rgba(20, 83, 45, 0.18);
	text-align: center;
}

.greeting {
	font-size: 28px;
	font-weight: bold;
	white-space: nowrap;
	margin-bottom: 35px;
	color: #14532d;
}

.form-group {
	width: min(600px, 100%);
	margin: 0 auto 20px;
	text-align: left;
}

label {
	display: block;
	margin-bottom: 8px;
	font-size: 18px;
	font-weight: bold;
	color: #14532d;
}

input[type="text"] {
	width: 100%;
	padding: 12px;
	border: 1px solid #86efac;
	border-radius: 7px;
	font-size: 16px;
	outline: none;
}

input[type="text"]:focus {
	border-color: #16a34a;
	box-shadow: 0 0 0 3px rgba(22, 163, 74, 0.15);
}

input[type="submit"] {
	width: min(600px, 100%);
	padding: 13px;
	margin-top: 8px;
	border: 0;
	border-radius: 7px;
	background: #16a34a;
	color: white;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
}

input[type="submit"]:hover {
	background: #15803d;
}
</style>
</head>

<body>
	<%
	AdminBean abean = (AdminBean) session.getAttribute("bean");
	ProductBean pbean = (ProductBean) request.getAttribute("pbean");
	%>

	<div class="card">

		<div class="greeting">
			Hello Mr. <%=abean.getaFName()%> <%=abean.getaLname()%> Here is the
			<%=pbean.getpName()%> Details to Update!
		</div>

		<form action="update" method="post">

			<div class="form-group">
				<label>Product Price:</label>
				<input type="text" name="pPrice"
					value="<%=pbean.getPrice()%>">
			</div>

			<div class="form-group">
				<label>Product Quantity:</label>
				<input type="text" name="pQuan"
					value="<%=pbean.getpQuantity()%>">
			</div>

			<input type="hidden" name="pCode"
				value="<%=pbean.getpCode()%>">

			<input type="submit" value="Update Details">
		</form>
	</div>
</body>
</html>