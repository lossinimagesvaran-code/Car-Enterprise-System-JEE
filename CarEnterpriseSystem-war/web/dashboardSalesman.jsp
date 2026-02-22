<%-- 
    Document   : dashboardSalesman
    Created on : May 6, 2025, 12:36:07 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="java.util.List"%>
<%@page import="com.carsalessystem.entity.Sale"%>

<%
    if (!"salesman".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Salesman Dashboard | Car Sales System</title>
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
            --success: #28a745;
            --warning: #ffc107;
            --info: #17a2b8;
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
            max-width: 1200px;
            margin: 3rem auto;
            padding: 0 2rem;
        }
        
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--secondary);
        }
        
        .welcome-message {
            font-size: 1.8rem;
            color: var(--primary);
            font-weight: 700;
            display: flex;
            align-items: center;
        }
        
        .welcome-message i {
            margin-right: 15px;
            color: var(--accent);
            font-size: 2rem;
        }
        
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin: 2rem 0;
        }
        
        .action-card {
            background: white;
            border-radius: 8px;
            padding: 1.5rem;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: all 0.3s;
            border: 1px solid rgba(0,0,0,0.1);
        }
        
        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.15);
        }
        
        .action-card i {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }
        
        .action-card h3 {
            color: var(--primary);
            margin-bottom: 0.5rem;
        }
        
        .action-card a {
            color: var(--dark);
            text-decoration: none;
            font-weight: 600;
            display: block;
        }
        
        .sales-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 2rem;
            background: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        
        .sales-table th, .sales-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid var(--chrome);
        }
        
        .sales-table th {
            background-color: var(--primary);
            color: white;
            font-weight: 600;
        }
        
        .sales-table tr:nth-child(even) {
            background-color: rgba(0,0,0,0.02);
        }
        
        .sales-table tr:hover {
            background-color: rgba(26, 58, 110, 0.05);
        }
        
        .status-badge {
            display: inline-block;
            padding: 0.3rem 0.6rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .status-booked {
            background-color: rgba(255, 193, 7, 0.2);
            color: #856404;
        }
        
        .status-paid {
            background-color: rgba(40, 167, 69, 0.2);
            color: #155724;
        }
        
        .action-link {
            color: var(--primary);
            text-decoration: none;
            margin-right: 1rem;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .action-link:hover {
            color: var(--accent);
        }
        
        .action-link i {
            margin-right: 5px;
        }
        
        .alert {
            padding: 1rem;
            margin-bottom: 2rem;
            border-radius: 6px;
            font-weight: 600;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        
        .alert i {
            margin-right: 12px;
            font-size: 1.5rem;
        }
        
        .alert-success {
            background-color: rgba(40, 167, 69, 0.15);
            color: var(--success);
            border-left: 5px solid var(--success);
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
        <div class="dashboard-header">
            <div class="welcome-message">
                <i class="fas fa-user-tie"></i> Welcome, <%= username %>!
            </div>
        </div>
        
        <c:if test="${not empty message}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${message}
            </div>
            <c:remove var="message" scope="session"/>
        </c:if>
        
        <div class="quick-actions">
            <div class="action-card">
                <i class="fas fa-user-cog"></i>
                <h3>Profile</h3>
                <a href="EditSalesmanProfile">Edit Profile</a>
            </div>
            
            <div class="action-card">
                <i class="fas fa-car"></i>
                <h3>Inventory</h3>
                <a href="ViewAvailableCars">View Available Cars</a>
            </div>
            
            <div class="action-card">
                <i class="fas fa-sync-alt"></i>
                <h3>Status</h3>
                <a href="UpdateCarStatus">Update Car Status</a>
            </div>
            
            <div class="action-card">
                <i class="fas fa-file-invoice-dollar"></i>
                <h3>Records</h3>
                <a href="ViewSalesRecords">View Sales Records</a>
            </div>
        </div>
        
        <h3 style="color: var(--primary); margin-top: 3rem;">
            <i class="fas fa-clipboard-list"></i> Your Assigned Sales
        </h3>
        
        <table class="sales-table">
            <thead>
                <tr>
                    <th>Sale ID</th>
                    <th>Customer</th>
                    <th>Car</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${assignedSales}" var="sale">
                    <tr>
                        <td>${sale.id}</td>
                        <td>${sale.customer.name}</td>
                        <td>${sale.car.model} (${sale.car.vin})</td>
                        <td>
                            <span class="status-badge status-${sale.status}">
                                ${sale.status}
                            </span>
                        </td>
                        <td>
                            <c:if test="${sale.status eq 'booked'}">
                                <a href="CollectPayment?saleId=${sale.id}" class="action-link">
                                    <i class="fas fa-money-bill-wave"></i> Collect Payment
                                </a>
                            </c:if>
                            <a href="AddSalesmanComment?saleId=${sale.id}" class="action-link">
                                <i class="fas fa-comment"></i> Add Comment
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
