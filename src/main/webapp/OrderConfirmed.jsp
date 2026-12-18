<%@page import="com.pack1.CustomerBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmed</title>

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
	width: min(560px, 94%);
	background: white;
	padding: 36px;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(20, 83, 45, 0.18);
	text-align: center;
}

.success-icon {
	width: 58px;
	height: 58px;
	margin: 0 auto 18px;
	display: flex;
	justify-content: center;
	align-items: center;
	border-radius: 50%;
	background: #dcfce7;
	color: #16a34a;
	font-size: 32px;
	font-weight: bold;
}

h1 {
	margin: 0 0 10px;
	font-size: 28px;
	color: #14532d;
}

.message {
	margin: 10px 0;
	font-size: 17px;
	line-height: 1.6;
	color: #334155;
}

.amount {
	margin: 22px 0;
	padding: 15px;
	background: #f0fdf4;
	border: 1px solid #bbf7d0;
	border-radius: 9px;
	font-size: 22px;
	font-weight: bold;
	color: #15803d;
}

.actions {
	display: grid;
	gap: 12px;
	margin-top: 26px;
}

.actions a {
	display: block;
	padding: 13px;
	border-radius: 8px;
	background: #16a34a;
	color: white;
	text-decoration: none;
	font-size: 16px;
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
	CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
	ProductBean pbean = (ProductBean) request.getAttribute("pbean");
	Integer reqQty = (Integer) request.getAttribute("reqQty");
	Integer totalAmount = (Integer) request.getAttribute("totalAmount");
	%>

	<div class="card">
		<div class="success-icon">✓</div>

		<h1>Order Confirmed</h1>

		<p class="message">
			Hello,
			<%=cbean.getcFName()%>
			<%=cbean.getcLName()%>!
		</p>

		<p class="message">
			You purchased <b><%=reqQty%></b> item(s) of <b><%=pbean.getpName()%></b>.
		</p>

		<div class="amount">
			Total Charged: ₹
			<%=totalAmount%>
		</div>

		<p class="message">Your order has been placed successfully.</p>

		<div class="actions">
			<a href="View2">View Products</a> <a class="logout" href="logout">Logout</a>
		</div>
	</div>
</body>
</html>