<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
        <%@ page isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- login.jsp -->
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login | MyShop</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
min-height: 100vh;
background: radial-gradient(circle at top left, #ffecd2, #fcb69f);
font-family: 'Segoe UI', system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
}
.auth-container {
background: linear-gradient(145deg, #ffffff, #f3f3f3);
border-radius: 24px;
box-shadow: 0 40px 80px rgba(0, 0, 0, 0.15);
overflow: hidden;
}
.auth-left {
background: linear-gradient(135deg, #667eea, #764ba2);
color: #fff;
padding: 50px;
}
.auth-left h2 {
font-weight: 700;
}
.auth-right {
padding: 50px;
}
.form-control {
border-radius: 14px;
padding: 14px 16px;
border: 1px solid #e0e0e0;
}
.form-control:focus {
border-color: #764ba2;
box-shadow: 0 0 0 0.15rem rgba(118, 75, 162, 0.25);
}
.btn-auth {
border-radius: 14px;
padding: 14px;
font-weight: 600;
background: linear-gradient(135deg, #667eea, #764ba2);
border: none;
}
.btn-auth:hover {
opacity: 0.9;
}
.auth-link {
color: #764ba2;
font-weight: 600;
text-decoration: none;
}
</style>
</head>
<body>


<div class="container d-flex align-items-center justify-content-center min-vh-100">
<div class="row w-100 justify-content-center">
<div class="col-lg-8">
<div class="row auth-container">
<div class="col-md-6 auth-left d-flex flex-column justify-content-center">
<h2>Welcome Back</h2>
<p class="mt-3">Shop smarter, faster, and better with MyShop. Log in to continue your journey.</p>
</div>
<div class="col-md-6 auth-right">
<h3 class="fw-bold mb-4">Login</h3>
<form action="loginData" method="post">
<div class="mb-4">
<label class="form-label">Email</label>
<input type="email" name="email" class="form-control" placeholder="you@example.com" required>
</div>
<div class="mb-4">
<label class="form-label">Password</label>
<input type="password" name="password" class="form-control" placeholder="••••••••" required>
</div>
<div class="d-grid">
<button type="submit" class="btn btn-auth btn-lg text-white">Login</button>
<c:if test="${not empty error }">
<p style="color:red">${error}</p>
</c:if>

</div>
</form>
<div class="text-center mt-4">
<small>New to MyShop?</small><br>
<a href="register" class="auth-link">Create an account</a>
</div>
</div>
</html>