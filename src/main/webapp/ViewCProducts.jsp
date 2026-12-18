<%@page import="com.pack1.CustomerBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Products</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	min-height: 100vh;
	padding: 35px 20px;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #eff6ff, #dbeafe);
	color: #172554;
}

.card {
	max-width: 1200px;
	margin: auto;
	padding: 30px;
	background: white;
	border-radius: 18px;
	box-shadow: 0 14px 35px rgba(30, 58, 138, 0.18);
	text-align: center;
}

h1 {
	margin: 0;
	font-size: 28px;
	color: #172554;
}

.subtitle {
	margin: 10px 0 28px;
	font-size: 16px;
	color: #475569;
}

.table-container {
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin: 10px 0 25px;
	font-size: 16px;
}

th, td {
	padding: 14px 12px;
	border: 1px solid #bfdbfe;
	text-align: center;
	white-space: nowrap;
}

th {
	background: #2563eb;
	color: white;
	font-size: 15px;
}

tr:nth-child(even) {
	background: #f8fbff;
}

tr:hover {
	background: #eff6ff;
}

.buy-btn {
	display: inline-block;
	padding: 8px 17px;
	border-radius: 7px;
	background: #2563eb;
	color: white;
	text-decoration: none;
	font-weight: bold;
}

.buy-btn:hover {
	background: #1d4ed8;
}

.logout {
	display: inline-block;
	padding: 11px 20px;
	border-radius: 8px;
	background: #dc2626;
	color: white;
	text-decoration: none;
	font-size: 16px;
	font-weight: bold;
}

.logout:hover {
	background: #b91c1c;
}
</style>
</head>

<body>
	<%
	CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
	ArrayList<ProductBean> al =
			(ArrayList<ProductBean>) request.getAttribute("CproductList");
	%>

	<div class="card">
		<h1>
			Hello, <%=cbean.getcFName()%> <%=cbean.getcLName()%>
		</h1>

		<p class="subtitle">Available Products</p>

		<div class="table-container">
			<table>
				<tr>
					<th>Product Code</th>
					<th>Product Name</th>
					<th>Company</th>
					<th>Price</th>
					<th>Available Quantity</th>
					<th>Action</th>
				</tr>

				<%
				if (al != null) {
					for (ProductBean pb : al) {
				%>
				<tr>
					<td><%=pb.getpCode()%></td>
					<td><%=pb.getpName()%></td>
					<td><%=pb.getPCompany()%></td>
					<td>₹ <%=pb.getPrice()%></td>
					<td><%=pb.getpQuantity()%></td>
					<td>
						<a class="buy-btn"
							href="Buy?pcode=<%=pb.getpCode()%>">Buy</a>
					</td>
				</tr>
				<%
					}
				}
				%>
			</table>
		</div>

		<a class="logout" href="logout">Logout</a>
	</div>
</body>
</html>