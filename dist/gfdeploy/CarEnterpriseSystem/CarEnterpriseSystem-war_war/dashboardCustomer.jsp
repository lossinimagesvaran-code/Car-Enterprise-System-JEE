<%-- 
    Document   : dashboardCustomer
    Created on : May 6, 2025, 1:34:36 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="com.carsalessystem.entity.Customer"%>
<%@ page session="true" %>

<%
    Customer customer = (Customer) session.getAttribute("loggedInCustomer");
    if (customer == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard | Car Sales System</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root {
            --primary: #1a3a6e; /* Deep automotive blue */
            --secondary: #6c757d; /* Neutral gray */
            --accent: #d62d1f; /* Vibrant red */
            --light: #f8f9fa; /* Light background */
            --dark: #212529; /* Dark text */
            --success: #28a745; /* Success green */
            --warning: #ffc107; /* Warning yellow */
            --info: #17a2b8; /* Info teal */
            --carbon: #343a40; /* Carbon fiber black */
            --racing: #e83e8c; /* Racing pink */
            --chrome: #e9ecef; /* Chrome silver */
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Montserrat', sans-serif;
            background-color: var(--light);
            color: var(--dark);
            line-height: 1.6;
        }
        
        /* Navigation */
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
            font-family: 'Montserrat', sans-serif;
            text-transform: uppercase;
            letter-spacing: 1px;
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
            position: relative;
        }
        
        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            padding: 0.5rem 0;
        }
        
        .nav-links a:hover {
            color: var(--accent);
        }
        
        .nav-links a:hover::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background-color: var(--accent);
        }
        
        .nav-links i {
            margin-right: 8px;
            color: var(--chrome);
        }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.7)), 
                        url('https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 6rem 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(26, 58, 110, 0.8) 0%, rgba(214, 45, 31, 0.6) 100%);
            z-index: 1;
        }
        
        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        
        .hero p {
            font-size: 1.3rem;
            max-width: 800px;
            margin: 0 auto 3rem;
            font-weight: 300;
            line-height: 1.8;
        }
        
        /* Dashboard Content */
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
        
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 2.5rem;
            margin-top: 3rem;
        }
        
        .card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: all 0.3s ease;
            border: 1px solid rgba(0,0,0,0.1);
        }
        
        .card:hover {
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
        
        /* Alerts */
        .alert {
            padding: 1.2rem;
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
            background-color: rgba(214, 45, 31, 0.15);
            color: var(--accent);
            border-left: 5px solid var(--accent);
        }
        
        /* Footer */
        footer {
            background: linear-gradient(135deg, var(--carbon) 0%, var(--primary) 100%);
            color: white;
            text-align: center;
            padding: 3rem 2rem;
            margin-top: 5rem;
            border-top: 3px solid var(--accent);
        }
        
        footer p {
            margin-bottom: 1rem;
        }
        
        .footer-links {
            display: flex;
            justify-content: center;
            list-style: none;
            margin: 2rem 0;
        }
        
        .footer-links li {
            margin: 0 1.5rem;
        }
        
        .footer-links a {
            color: white;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-links a:hover {
            color: var(--accent);
        }
        
        .social-icons {
            display: flex;
            justify-content: center;
            margin: 2rem 0;
        }
        
        .social-icons a {
            color: white;
            font-size: 1.5rem;
            margin: 0 1rem;
            transition: all 0.3s;
        }
        
        .social-icons a:hover {
            color: var(--accent);
            transform: translateY(-5px);
        }
        
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                padding: 1rem;
            }
            
            .nav-links {
                margin-top: 1.5rem;
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .nav-links li {
                margin: 0.5rem 1rem;
            }
            
            .hero h1 {
                font-size: 2.5rem;
            }
            
            .hero p {
                font-size: 1.1rem;
            }
            
            .dashboard-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .welcome-message {
                margin-bottom: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <a href="dashboardCustomer.jsp" class="logo">
            <i class="fas fa-car"></i> Car Sales System
        </a>
        <ul class="nav-links">
            <li><a href="ViewAvailableCars"><i class="fas fa-search"></i> Browse Cars</a></li>
            <li><a href="viewPurchaseHistory.jsp"><i class="fas fa-history"></i> My Purchases</a></li>
            <li><a href="editCustomerProfile.jsp"><i class="fas fa-user-cog"></i> Profile</a></li>
            <li><a href="Logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>
    
    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <h1>Welcome Back, <%= customer.getName() %>!</h1>
            <p>Discover your perfect vehicle from our collection or manage your existing purchases with ease</p>
        </div>
    </section>
    
    <!-- Main Content -->
    <div class="container">
        <!-- Alerts -->
        <c:if test="${not empty message}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> ${message}
            </div>
            <c:remove var="message" scope="session"/>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
            <c:remove var="error" scope="session"/>
        </c:if>
        
        <div class="dashboard-header">
            <div class="welcome-message">
                <i class="fas fa-tachometer-alt"></i> Your Dashboard
            </div>
        </div>
        
        <div class="dashboard-cards">
            <!-- Quick Actions Card -->
            <div class="card">
                <div class="card-header">
                    <i class="fas fa-bolt"></i> Quick Actions
                </div>
                <div class="card-body">
                    <ul>
                        <li><a href="ViewAvailableCars"><i class="fas fa-search"></i> Browse Available Cars</a></li>
                        <li><a href="viewPurchaseHistory.jsp"><i class="fas fa-receipt"></i> View Purchase History</a></li>
                        <li><a href="GiveFeedback"><i class="fas fa-comment-alt"></i> Provide Feedback</a></li>
                        <li><a href="editCustomerProfile.jsp"><i class="fas fa-cog"></i> Update Profile</a></li>
                    </ul>
                </div>
            </div>
            
            <!-- Recent Activity Card -->
            <div class="card">
                <div class="card-header">
                    <i class="fas fa-clock"></i> Recent Activity
                </div>
                <div class="card-body">
                    <p>Your recent purchases and activity will appear here</p>
                    <div style="text-align: center; margin-top: 2rem;">
                        <i class="fas fa-car-side" style="font-size: 3rem; color: var(--secondary); opacity: 0.5;"></i>
                    </div>
                </div>
            </div>
    
    <!-- Footer -->
    <footer>
        <div class="social-icons">
            <a href="#"><i class="fab fa-facebook"></i></a>
            <a href="#"><i class="fab fa-twitter"></i></a>
            <a href="#"><i class="fab fa-instagram"></i></a>
            <a href="#"><i class="fab fa-linkedin"></i></a>
            <a href="#"><i class="fab fa-youtube"></i></a>
        </div>
        <p>&copy; 2023 Car Sales System. All rights reserved.</p>
        <p><i class="fas fa-phone"></i> (555) 123-4567 | <i class="fas fa-envelope"></i> info@carsales.com</p>
    </footer>
</body>
</html>