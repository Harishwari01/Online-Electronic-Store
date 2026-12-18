<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout</title>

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
	width: min(480px, 94%);
	padding: 38px;
	text-align: center;
	background: white;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(30, 58, 138, 0.18);
}

.icon {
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
	margin: 0;
	font-size: 28px;
	color: #166534;
}

p {
	margin: 12px 0 28px;
	color: #475569;
	font-size: 16px;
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
}

.actions a:hover {
	background: #1d4ed8;
}
</style>
</head>

<body>
	<%
	String msg = (String) request.getAttribute("msg");
	%>

	<div class="card">
		<div class="icon">✓</div>

		<h1><%=msg%></h1>

		<p>Select a login option to continue.</p>

		<div class="actions">
			<a href="AdminLogin.html">Admin Login</a>
			<a href="CustomerLogin.html">Customer Login</a>
		</div>
	</div>
</body>
</html>