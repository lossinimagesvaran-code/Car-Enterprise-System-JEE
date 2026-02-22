<%-- 
    Document   : dashboardStaff
    Created on : May 5, 2025, 10:03:53 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="com.carsalessystem.entity.Staff"%>
<%
    if (session.getAttribute("role") == null || !"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
    Staff staff = (Staff) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Staff Dashboard | Car Sales System</title>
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
            --danger: #dc3545;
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
        
        .management-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }
        
        .management-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: all 0.3s ease;
            border: 1px solid rgba(0,0,0,0.1);
        }
        
        .management-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 20px rgba(0,0,0,0.15);
        }
        
        .card-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--carbon) 100%);
            color: white;
            padding: 1.2rem;
            font-weight: 700;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
            border-bottom: 3px solid var(--accent);
        }
        
        .card-header i {
            margin-right: 12px;
            font-size: 1.4rem;
        }
        
        .card-body {
            padding: 2rem;
        }
        
        .card-body ul {
            list-style: none;
        }
        
        .card-body li {
            margin-bottom: 1.2rem;
            padding-bottom: 1rem;
            border-bottom: 1px dashed var(--secondary);
        }
        
        .card-body li:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }
        
        .card-body a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
            transition: all 0.3s;
            font-size: 1.1rem;
        }
        
        .card-body a:hover {
            color: var(--accent);
            transform: translateX(5px);
        }
        
        .card-body i {
            margin-right: 12px;
            color: var(--accent);
            font-size: 1.2rem;
            transition: all 0.3s;
        }
        
        .card-body a:hover i {
            transform: scale(1.2);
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
        
        .alert-danger {
            background-color: rgba(220, 53, 69, 0.15);
            color: var(--danger);
            border-left: 5px solid var(--danger);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <a href="dashboardStaff.jsp" class="logo">
            <i class="fas fa-car"></i> Car Sales System
        </a>
        <ul class="nav-links">
            <li><a href="dashboardStaff.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
            <li><a href="ViewSalesmen"><i class="fas fa-user-tie"></i> Salesmen</a></li>
            <li><a href="ViewCustomer"><i class="fas fa-users"></i> Customers</a></li>
            <li><a href="ViewCar"><i class="fas fa-car"></i> Cars</a></li>
            <li><a href="ViewStaff"><i class="fas fa-users-cog"></i> Staff</a></li>
            <li><a href="Logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>
    
    <!-- Main Content -->
    <div class="container">
        <div class="dashboard-header">
            <div class="welcome-message">
                <i class="fas fa-user-shield"></i> Welcome, <%= staff.getName() %>
            </div>
        </div>
        
        <c:if test="${not empty message}">
            <div class="alert alert-${messageType}">
                <i class="fas ${messageType == 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i> ${message}
            </div>
            <c:remove var="message" scope="session"/>
            <c:remove var="messageType" scope="session"/>
        </c:if>
        
        <div class="management-grid">
            <!-- Staff Management -->
            <div class="management-card">
                <div class="card-header">
                    <i class="fas fa-users-cog"></i> Staff Management
                </div>
                <div class="card-body">
                    <ul>
                        <li><a href="ViewStaff"><i class="fas fa-list"></i> View All Staff</a></li>
                        <li><a href="addStaff.jsp"><i class="fas fa-user-plus"></i> Add New Staff</a></li>
                        <li><a href="SearchStaff"><i class="fas fa-search"></i> Search Staff</a></li>
                    </ul>
                </div>
            </div>
            
            <!-- Salesmen Management -->
            <div class="management-card">
                <div class="card-header">
                    <i class="fas fa-user-tie"></i> Salesmen Management
                </div>
                <div class="card-body">
                    <ul>
                        <li><a href="ViewSalesman"><i class="fas fa-list"></i> View All Salesmen</a></li>
                        <li><a href="addSalesman.jsp"><i class="fas fa-user-plus"></i> Add New Salesman</a></li>
                        <li><a href="ApproveSalesman"><i class="fas fa-user-check"></i> Approve Salesmen</a></li>
                        <li><a href="SearchSalesman"><i class="fas fa-search"></i> Search Salesmen</a></li>
                    </ul>
                </div>
            </div>
            
            <!-- Customer Management -->
            <div class="management-card">
                <div class="card-header">
                    <i class="fas fa-users"></i> Customer Management
                </div>
                <div class="card-body">
                    <ul>
                        <li><a href="ViewCustomer"><i class="fas fa-list"></i> View All Customers</a></li>
                        <li><a href="addCustomer.jsp"><i class="fas fa-user-plus"></i> Add New Customer</a></li>
                        <li><a href="SearchCustomer"><i class="fas fa-search"></i> Search Customers</a></li>
                    </ul>
                </div>
            </div>
            
            <!-- Car Management -->
            <div class="management-card">
                <div class="card-header">
                    <i class="fas fa-car"></i> Car Management
                </div>
                <div class="card-body">
                    <ul>
                        <li><a href="ViewCar"><i class="fas fa-list"></i> View All Cars</a></li>
                        <li><a href="addCar.jsp"><i class="fas fa-plus"></i> Add New Car</a></li>
                        <li><a href="SearchCar"><i class="fas fa-search"></i> Search Cars</a></li>
                    </ul>
                </div>
            </div>
            
            <!-- Reports & Analytics -->
            <div class="management-card">
                <div class="card-header">
                    <i class="fas fa-chart-bar"></i> Reports & Analytics
                </div>
                <div class="card-body">
                    <ul>
                        <li><a href="ViewPayment"><i class="fas fa-money-bill-wave"></i> View Payments</a></li>
                        <li><a href="ViewFeedback"><i class="fas fa-comment"></i> View Feedback</a></li>
                        <li><a href="Report"><i class="fas fa-file-alt"></i> Generate Reports</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
