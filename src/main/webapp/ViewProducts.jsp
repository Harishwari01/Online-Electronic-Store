<%@ page import="java.util.ArrayList"%>
<%@ page import="com.pack1.ProductBean"%>
<%@ page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Products</title>
<style>body{margin:0;padding:35px 20px;font-family:Arial,sans-serif;background:#f0fdf4;color:#14532d}.card{max-width:1100px;margin:auto;padding:30px;text-align:center;background:white;border-radius:16px;box-shadow:0 16px 38px #16653425}table{width:100%;border-collapse:collapse;margin:20px 0;font-size:15px}th,td{padding:12px;border:1px solid #bbf7d0}th{background:#16a34a;color:white}tr:nth-child(even){background:#f6fff8}a{color:#15803d;font-weight:bold}.action{display:inline-block;margin:8px;padding:10px 18px;border-radius:7px;background:#16a34a;color:white;text-decoration:none}.action:hover{background:#15803d}</style>
</head>
<body>
	<div class="card"><h1>
			<%
			AdminBean abean = (AdminBean) session.getAttribute("bean");
			ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("productsList");

			String msg = (String) request.getAttribute("msg");

			if (abean != null) {
				out.println("Hello Mr. " + abean.getaFName() + " " + abean.getaLname() + "<br><br>");
			}

			// Displays a message when a product was not found or deletion failed.
			if (msg != null) {
				out.println(msg + "<br><br>");
			}
			%>

			<u>Product Details</u><br>
			<br>

			<table border="5">
				<tr>
					<th>Product Code</th>
					<th>Product Name</th>
					<th>Company</th>
					<th>Price</th>
					<th>Quantity</th>
					<th>Edit</th>
					<th>Delete</th>
				</tr>

				<%
				// Displays every product row stored in the session productsList.
				if (al != null) {
					for (ProductBean pb : al) {
				%>
				<tr>
					<td><%=pb.getpCode()%></td>
					<td><%=pb.getpName()%></td>
					<td><%=pb.getPCompany()%></td>
					<td><%=pb.getPrice()%></td>
					<td><%=pb.getpQuantity()%></td>

					<td><a href="Edit?pcode=<%=pb.getpCode()%>"> Edit </a></td>

					<td><a href="Delete?pcode=<%=pb.getpCode()%>"> Delete </a></td>
				</tr>
				<%
				}
				}
				%>
			</table>

			<br> <a class="action" href="AddProduct.html">Add Product</a><a class="action"
				href="logout">Logout</a>
		</h1></div>
</body>
</html>
