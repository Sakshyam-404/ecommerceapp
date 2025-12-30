

<%if(session.getAttribute("userInfo")==null){
	response.sendRedirect(request.getContextPath()+"/login");}
	%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page isELIgnored="false" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f5f5f5;
            font-family: 'Poppins', sans-serif;
        }

        .card {
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
        }

        .order-header {
            background: #ff4c60;
            color: white;
            border-radius: 15px 15px 0 0;
            padding: 20px;
        }

        .order-title {
            font-size: 1.6rem;
            font-weight: 700;
        }

        .order-meta {
            font-size: 0.9rem;
            opacity: 0.9;
        }

        .table th {
            background-color: #f0f0f0;
        }

        .price {
            color: #ff4c60;
            font-weight: 700;
        }

        .btn-primary {
            background: #ff4c60;
            border: none;
            border-radius: 50px;
            padding: 8px 25px;
        }

        .btn-primary:hover {
            background: #ff2a45;
        }
    </style>
</head>
<body>

<div class="container my-5">
    <div class="card">

        <!-- Header -->
        <div class="order-header">
            <div class="order-title">Order Placed Successfully</div>
            
            <div class="order-meta">
                Order ID: #${order.orderid} <br>
                Date: ${order.timestampDateTime}
            </div>
        </div>

        <!-- Body -->
        <div class="card-body">

            <h5 class="mb-3">Order Summary</h5>

            <table class="table table-bordered align-middle">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th width="120">Quantity</th>
                        <th width="120">Price</th>
                        <th width="140">Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${order.orderitems}" var="item">
                        <tr>
                            <td>${item.productinfos.name}</td>
                            <td class="price">₹ ${item.productinfos.price}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

<%--             <div class="text-end mt-3">
                <h5>Total Amount: 
                    <span class="price">₹ ${order.totalAmount}</span>
                </h5>
            </div> --%>

            <hr>

            <div class="d-flex justify-content-between">
                <a href="dashboard" class="btn btn-outline-secondary">
                    Continue Shopping
                </a>

                <a href="${pageContext.request.contextPath}/order" class="btn btn-primary">
                    View My Orders
                </a>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
