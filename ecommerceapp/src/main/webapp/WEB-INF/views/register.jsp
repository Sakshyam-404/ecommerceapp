<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page isELIgnored="false" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create Account | MyShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background: linear-gradient(120deg, #e0c3fc, #8ec5fc);
            font-family: 'Segoe UI', system-ui, sans-serif;
        }

        .register-card {
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 40px 80px rgba(0, 0, 0, 0.15);
            overflow: hidden;
        }

        .register-left {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #ffffff;
            padding: 50px;
        }

        .register-left h2 {
            font-weight: 700;
        }

        .register-right {
            padding: 50px;
        }

        .form-control {
            border-radius: 14px;
            padding: 14px 16px;
        }

        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.15rem rgba(102, 126, 234, 0.25);
        }

        .btn-register {
            background: linear-gradient(135deg, #667eea, #764ba2);
            border: none;
            border-radius: 14px;
            padding: 14px;
            font-weight: 600;
        }

        .btn-register:hover {
            opacity: 0.9;
        }

        .auth-link {
            color: #667eea;
            font-weight: 600;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container d-flex align-items-center justify-content-center min-vh-100">
    <div class="col-lg-9">
        <div class="row register-card">

            <!-- Left Section -->
            <div class="col-md-6 register-left d-flex flex-column justify-content-center">
                <h2>Create Your Account</h2>
                <p class="mt-3">
                    Join MyShop and enjoy a modern, smooth, and secure shopping experience.
                </p>
            </div>

            <!-- Right Section -->
            <div class="col-md-6 register-right">
                <h3 class="fw-bold mb-4">Sign Up</h3>

                <form action="registerData" method="post">
                    <div class="mb-4">
                        <label class="form-label">Full Name</label>
                        <input type="text" name="name" class="form-control"
                               placeholder="John Doe" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control"
                               placeholder="you@example.com" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Password</label>
                        <input type="password" name="password" class="form-control"
                               p required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Confirm Password</label>
                        <input type="password" name="confirmPassword" class="form-control"
                              required>
                    </div>

                    <div class="d-grid">
                        <button type="submit" class="btn btn-register btn-lg text-white">
                            Create Account
                        </button>
                        <c:if test="${not empty error}">
                        <p style="color:red">${error }</p>
                        </c:if>
                    </div>
                </form>

                <div class="text-center mt-4">
                    <small>Already have an account?</small><br>
                    <a href="login" class="auth-link">Login here</a>
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
