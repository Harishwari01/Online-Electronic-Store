<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Addproduct.jsp</title>
<style>body{margin:0;min-height:100vh;display:grid;place-items:center;font-family:Arial,sans-serif;background:#f0fdf4;color:#14532d}.card{width:min(520px,90%);padding:35px;text-align:center;background:white;border-radius:16px;box-shadow:0 16px 38px #16653425}a{display:block;margin:10px;padding:10px;border-radius:7px;background:#16a34a;color:white;text-decoration:none;font-size:15px}</style>
</head>
<body>
	<div class="card"><h1>
			<%
			AdminBean abean = (AdminBean) session.getAttribute("bean");
			String data = (String) request.getAttribute("msg");
			out.println("Mr." + abean.getaFName() + " " + abean.getaLname() + " " + data + "<br><br>");
			%>
		   <a href="AddProduct.html">Add Product</a> <br> 
		   <a href="view1">View Products</a><br> 
		   <a href="logout">Logout</a><br>
		</h1></div>

</body>
</html>
