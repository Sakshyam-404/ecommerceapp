<%if(session.getAttribute("userInfo")==null){
	response.sendRedirect(request.getContextPath()+"/login");}
	%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Placed Orders</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f5f5f5;
            min-height: 100vh;
        }

        .orders-container {
            max-width: 1100px;
            margin: 40px auto;
        }

        .orders-card {
            background: #ffffff;
            border-radius: 18px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
            padding: 30px;
        }

        .orders-title {
            font-size: 2rem;
            font-weight: 700;
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
        }

        thead {
            background-color: #f8f8f8;
        }

        th {
            font-weight: 600;
            color: #444;
            text-align: center;
            padding: 12px;
        }

        td {
            text-align: center;
            padding: 12px;
            vertical-align: middle;
            color: #555;
        }

        tbody tr:hover {
            background-color: #fafafa;
        }

        .price {
            font-weight: 600;
            color: #ff4c60;
        }

        .order-date {
            font-size: 0.9rem;
            color: #777;
        }
    </style>
</head>
<body>

<div class="orders-container">
    <div class="orders-card">

        <div class="orders-title">Placed Orders</div>

        <div class="table-responsive">
            <table class="table table-bordered align-middle">
                <thead>
                <tr>
                    <th>Order ID</th>
                    <th>User Name</th>
                    <th>Product Name</th>
                    <th>Quantity</th>
                    <th>Total Price</th>
                    <th>Order Date</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="order" items="${order}">
                    <c:forEach var="item" items="${order.orderitems}">
                        <tr>
                            <td>${order.orderid}</td>
                            <td>${order.userInfo.name}</td>
                            <td>${item.productinfos.name}</td>
                            <td>1</td>
                            <td class="price">₹ ${item.productinfos.price}</td>
                            <td class="order-date">${order.timestampDateTime}</td>
                        </tr>
                    </c:forEach>
                </c:forEach>
                </tbody>
            </table>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
