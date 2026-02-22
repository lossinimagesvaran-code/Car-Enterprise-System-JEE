<%-- 
    Document   : collectPayment
    Created on : May 6, 2025, 1:07:17 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page session="true" %>

<%
    if (!"salesman".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Collect Payment | Car Sales System</title>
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
            --racing: #e83e8c;
            --chrome: #e9ecef;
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
        }
        
        .navbar {
            background-color: var(--carbon);
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
            border-bottom: 3px solid var(--accent);
        }
        
        .logo {
            color: white;
            font-size: 1.8rem;
            font-weight: 700;
            text-decoration: none;
            display: flex;
            align-items: center;
        }
        
        .logo i {
            margin-right: 10px;
            color: var(--accent);
        }
        
        .nav-links {
            display: flex;
            list-style: none;
        }
        
        .nav-links li {
            margin-left: 2rem;
        }
        
        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: flex;
            align-items: center;
        }
        
        .nav-links a:hover {
            color: var(--accent);
        }
        
        .nav-links i {
            margin-right: 8px;
        }
        
        .container {
            max-width: 800px;
            margin: 3rem auto;
            padding: 0 2rem;
        }
        
        .card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            padding: 2rem;
            border: 1px solid rgba(0,0,0,0.1);
        }
        
        .card-header {
            color: var(--primary);
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid var(--accent);
            display: flex;
            align-items: center;
        }
        
        .card-header i {
            margin-right: 15px;
            color: var(--accent);
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--primary);
        }
        
        input[type="text"],
        input[type="number"],
        input[type="password"],
        select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid var(--secondary);
            border-radius: 4px;
            font-size: 1rem;
            transition: all 0.3s;
        }
        
        input:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 2px rgba(26, 58, 110, 0.2);
        }
        
        .btn {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            transition: all 0.3s;
            display: inline-block;
            margin-top: 1rem;
        }
        
        .btn:hover {
            background-color: var(--accent);
            transform: translateY(-2px);
        }
        
        .btn-secondary {
            background-color: var(--secondary);
        }
        
        .btn-secondary:hover {
            background-color: var(--carbon);
        }
        
        .info-display {
            background-color: rgba(26, 58, 110, 0.1);
            padding: 1rem;
            border-radius: 4px;
            margin-bottom: 1rem;
            border-left: 4px solid var(--primary);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <a href="dashboardSalesman.jsp" class="logo">
            <i class="fas fa-car"></i> Car Sales System
        </a>
        <ul class="nav-links">
            <li><a href="dashboardSalesman.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
            <li><a href="ViewSalesRecords"><i class="fas fa-receipt"></i> Sales Records</a></li>
            <li><a href="Logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>
    
    <!-- Main Content -->
    <div class="container">
        <div class="card">
            <div class="card-header">
                <i class="fas fa-money-bill-wave"></i> Collect Payment
            </div>
            
            <c:if test="${not empty sale}">
                <form action="CollectPayment" method="post">
                    <input type="hidden" name="saleId" value="${sale.id}">
                    
                    <div class="form-group info-display">
                        <label>Customer:</label>
                        <p>${sale.customer.name}</p>
                    </div>
                    
                    <div class="form-group info-display">
                        <label>Car Details:</label>
                        <p>${sale.car.model} (VIN: ${sale.car.vin})</p>
                    </div>
                    
                    <div class="form-group">
                        <label for="amount">Payment Amount (USD):</label>
                        <input type="number" step="0.01" name="amount" id="amount" value="${sale.car.price}" required>
                    </div>
                    
                    <button type="submit" class="btn">
                        <i class="fas fa-check-circle"></i> Submit Payment
                    </button>
                    <a href="dashboardSalesman.jsp" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </form>
            </c:if>
        </div>
    </div>
</body>
</html>
