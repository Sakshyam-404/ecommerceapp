<%if(session.getAttribute("userInfo")==null){
	response.sendRedirect(request.getContextPath()+"/login");
	out.print("This is running");}
	%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.name}</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f5f5f5;
            min-height: 100vh;
        }

        /* Navbar */
        .navbar {
            background-color: #ffffff;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            border-bottom-left-radius: 10px;
            border-bottom-right-radius: 10px;
        }
        .navbar-brand {
            font-weight: 700;
            color: #333 !important;
        }
        .nav-link {
            color: #555 !important;
            font-weight: 500;
        }
        .nav-link:hover {
            color: #ff4c60 !important;
        }

        /* Product Detail Card */
        .product-detail {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
            padding: 30px;
        }

        /* Image wrapper for consistent responsive sizing */
        .image-wrapper {
            width: 100%;
            padding-top: 75%; /* 4:3 aspect ratio */
            position: relative;
            background-color: #f8f8f8;
            border-radius: 15px;
            overflow: hidden;
            margin-bottom: 20px;
        }

        .product-image {
            position: absolute;
            top: 0; left: 0;
            width: 100%;
            height: 100%;
            object-fit: contain; /* show full image without cropping */
            display: block;
        }

        .product-title {
            font-size: 2rem;
            font-weight: 700;
            color: #333;
        }

        .product-price {
            font-size: 1.8rem;
            font-weight: 700;
            color: #ff4c60;
            margin: 15px 0;
        }

        .product-desc {
            color: #666;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .buy-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .qty-input {
            width: 80px;
            text-align: center;
            border-radius: 50px;
        }

        .btn-buy {
            background: #ff4c60;
            color: #fff;
            border-radius: 50px;
            padding: 10px 30px;
            font-size: 1rem;
            transition: 0.3s;
        }

        .btn-buy:hover {
            background: #ff2a45;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg px-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">E-Shop</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dashboard">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/order">Orders</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <!-- Product Info -->
    <div class="container my-5">
        <div class="row g-4 align-items-center">

            <!-- Image -->
            <div class="col-md-6">
                <div class="image-wrapper">
                    <img src="${pageContext.request.contextPath}/product/${product.imagePath}"
                         class="product-image"
                         alt="${product.name}">
                </div>
            </div>

            <!-- Details -->
            <div class="col-md-6">
                <div class="product-detail">

                    <h2 class="product-title">${product.name}</h2>

                    <div class="product-price">
                        ₹ ${product.price}
                    </div>

                    <p class="product-desc">
                        ${product.description}
                    </p>

                    <div class="buy-section">
                        <input type="number" class="form-control qty-input" value="1" min="1">
                        <a href="${pageContext.request.contextPath}/order/${product.pid}" class="btn btn-buy">Buy Now</a>
                    </div>

                </div>
            </div>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

