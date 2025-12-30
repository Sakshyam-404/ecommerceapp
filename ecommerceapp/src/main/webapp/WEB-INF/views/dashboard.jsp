<%if(session.getAttribute("userInfo")==null){
	response.sendRedirect(request.getContextPath()+"/login");
	}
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
    <title>Customer Dashboard</title>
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

        /* Welcome Text */
        .welcome {
            font-size: 2rem;
            color: #333;
            font-weight: 700;
            margin: 25px 0;
            text-align: center;
        }

        /* Product Grid */
        .product-card {
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            background: #fff;
            display: flex;
            flex-direction: column;
            height: 100%;
        }
        .product-card:hover {
            transform: translateY(-8px) scale(1.03);
            box-shadow: 0 15px 25px rgba(0,0,0,0.15);
        }

        /* Image wrapper ensures consistent height */
        .image-wrapper {
            position: relative;
            width: 100%;
            padding-top: 75%; /* 4:3 aspect ratio */
            overflow: hidden;
            background-color: #f8f8f8;
        }
        .image-wrapper img {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            object-fit: contain;
            display: block;
        }

        .product-card .card-body {
            padding: 15px;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }
        .product-card .card-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: #333;
        }
        .product-card .card-text {
            color: #666;
            margin: 8px 0;
            flex-grow: 1; /* pushes price and button to bottom */
        }
        .price {
            font-weight: 700;
            color: #ff4c60;
            font-size: 1.2rem;
        }
        .btn-buy {
            background: #ff4c60;
            color: #fff;
            border-radius: 50px;
            padding: 6px 20px;
            transition: 0.3s;
            text-align: center;
        }
        .btn-buy:hover {
            background: #ff2a45;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg px-4">
        <a class="navbar-brand" href="#">E-Shop</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/dashboard">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/order">Orders</a></li>
             
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/logout">Logout</a></li>
            </ul>
        </div>
    </nav>

    <!-- Welcome -->
    <div class="container">
        <div class="welcome">Welcome, Customer! Explore Our Products</div>

        <!-- Products Grid -->
        <div class="row g-4">
        <c:forEach items="${allprodList}" var="p">
            <div class="col-lg-3 col-md-4 col-sm-6 d-flex">
                <div class="product-card card w-100">
                    <div class="image-wrapper">
                        <img src="${pageContext.request.contextPath}/product/${p.imagePath}" alt="${p.name}">
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">${p.name}</h5>
                        <p class="card-text">${p.shortDeString}</p>
                        <div class="price">₹${p.price}</div>
                        <a href="${pageContext.request.contextPath}/dashboard/${p.pid}" class="btn btn-buy mt-2">Buy Now</a>
                    </div>
                </div>
            </div>
        </c:forEach>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
