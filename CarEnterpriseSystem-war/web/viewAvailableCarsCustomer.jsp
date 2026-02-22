<%-- 
    Document   : viewAvailableCarsCustomer
    Created on : May 8, 2025, 3:13:10 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page session="true" %>

<%
    if (!"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Available Cars | Car Sales System</title>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --primary: #1a3a6e;
                --secondary: #6c757d;
                --accent: #d62d1f;
                --light: #f8f9fa;
                --dark: #212529;
                --carbon: #343a40;
                --chrome: #e9ecef;
                --success: #28a745;
            }
            
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Montserrat', sans-serif;
            }
            
            body {
                background-color: var(--light);
                color: var(--dark);
                line-height: 1.6;
                padding: 2rem;
            }
            
            .container {
                max-width: 1200px;
                margin: 0 auto;
            }
            
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 2rem;
            }
            
            .header h2 {
                color: var(--primary);
                font-size: 1.8rem;
                display: flex;
                align-items: center;
            }
            
            .header h2 i {
                margin-right: 15px;
                color: var(--accent);
            }
            
            .car-table {
                width: 100%;
                border-collapse: collapse;
                background: white;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                border-radius: 8px;
                overflow: hidden;
            }
            
            .car-table th {
                background: linear-gradient(135deg, var(--primary) 0%, var(--carbon) 100%);
                color: white;
                padding: 1rem;
                text-align: left;
                font-weight: 600;
            }
            
            .car-table td {
                padding: 1rem;
                border-bottom: 1px solid var(--chrome);
            }
            
            .car-table tr:last-child td {
                border-bottom: none;
            }
            
            .car-table tr:hover {
                background-color: rgba(26, 58, 110, 0.05);
            }
            
            .btn-book {
                background-color: var(--success);
                color: white;
                border: none;
                padding: 0.5rem 1rem;
                border-radius: 4px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                display: inline-flex;
                align-items: center;
            }
            
            .btn-book:hover {
                background-color: #218838;
                transform: translateY(-2px);
            }
            
            .btn-book i {
                margin-right: 8px;
            }
            
            .back-link {
                display: inline-flex;
                align-items: center;
                margin-top: 1.5rem;
                color: var(--primary);
                text-decoration: none;
                font-weight: 600;
                transition: color 0.3s;
            }
            
            .back-link:hover {
                color: var(--accent);
            }
            
            .back-link i {
                margin-right: 0.5rem;
            }
            
            .price {
                font-weight: 600;
                color: var(--primary);
            }
            
            .car-image {
                width: 80px;
                height: 60px;
                object-fit: cover;
                border-radius: 4px;
                background-color: var(--chrome);
                display: flex;
                align-items: center;
                justify-content: center;
                color: var(--secondary);
            }
            
            .car-image i {
                font-size: 2rem;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h2><i class="fas fa-car-side"></i> Available Cars</h2>
            </div>
            
            <table class="car-table">
                <thead>
                    <tr>
                        <th></th>
                        <th>Model</th>
                        <th>Brand</th>
                        <th>VIN</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${carList}" var="car">
                        <tr>
                            <td>
                                <div class="car-image">
                                    <i class="fas fa-car"></i>
                                </div>
                            </td>
                            <td>${car.model}</td>
                            <td>${car.brand}</td>
                            <td>${car.vin}</td>
                            <td class="price">$${car.price}</td>
                            <td>
                                <form action="BookCar" method="post">
                                    <input type="hidden" name="carId" value="${car.id}">
                                    <!-- CSRF Protection Added Here -->
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}">
                                    <button type="submit" class="btn-book">
                                        <i class="fas fa-calendar-check"></i> Book Now
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            
            <a href="dashboardCustomer.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>