<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AdminLogin.jsp</title>
<style>body{margin:0;min-height:100vh;display:grid;place-items:center;font-family:Arial,sans-serif;background:#eff6ff;color:#172554}.card{width:min(450px,90%);padding:30px;text-align:center;background:white;border-radius:16px;box-shadow:0 16px 38px #1e3a8a25}h1{color:#dc2626}</style>
</head>
<body>
	<div class="card">
		<%
		String message = (String) request.getAttribute("msg");
		out.println("<h1>" + message + "</h1>");
		%>
		<%@ include file="AdminLogin.html" %>


	</div>

</body>
</html>
