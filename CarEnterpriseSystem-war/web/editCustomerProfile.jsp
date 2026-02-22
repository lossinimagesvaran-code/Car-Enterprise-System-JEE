<%-- 
    Document   : editCustomerProfile
    Created on : May 6, 2025, 1:35:48 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="javax.servlet.http.HttpSession"%>
<%@page import="com.carsalessystem.entity.Customer"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Customer customer = (Customer) session.getAttribute("loggedInCustomer");
    if (customer == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profile | Car Sales System</title>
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
            
            .container {
                max-width: 800px;
                margin: 3rem auto;
                background: white;
                padding: 2rem;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }
            
            h2 {
                color: var(--primary);
                margin-bottom: 1.5rem;
                border-bottom: 2px solid var(--accent);
                padding-bottom: 0.5rem;
                display: flex;
                align-items: center;
            }
            
            h2 i {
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
            input[type="password"] {
                width: 100%;
                padding: 0.75rem;
                border: 1px solid var(--secondary);
                border-radius: 4px;
                font-size: 1rem;
                transition: border 0.3s;
            }
            
            input[type="text"]:focus,
            input[type="password"]:focus {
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
                display: inline-flex;
                align-items: center;
            }
            
            .btn:hover {
                background-color: var(--accent);
                transform: translateY(-2px);
            }
            
            .btn i {
                margin-right: 8px;
            }
            
            .back-link {
                display: inline-flex;
                align-items: center;
                margin-top: 1.5rem;
                color: var(--primary);
                text-decoration: none;
                font-weight: 600;
                transition: all 0.3s;
            }
            
            .back-link:hover {
                color: var(--accent);
                transform: translateX(-5px);
            }
            
            .back-link i {
                margin-right: 0.5rem;
            }
            
            .alert {
                padding: 1rem;
                margin-bottom: 1.5rem;
                border-radius: 4px;
                font-weight: 600;
                display: flex;
                align-items: center;
            }
            
            .alert-success {
                background-color: rgba(40, 167, 69, 0.15);
                color: var(--success);
                border-left: 5px solid var(--success);
            }
            
            .alert i {
                margin-right: 10px;
                font-size: 1.2rem;
            }
        </style>
    </head>
    <body>
        <!-- Navigation -->
        <nav class="navbar">
            <a href="dashboardCustomer.jsp" class="logo">
                <i class="fas fa-car"></i> Car Sales System
            </a>
        </nav>
        
        <div class="container">
            <h2><i class="fas fa-user-cog"></i> Edit Profile</h2>
            
            <c:if test="${not empty message}">
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i> ${message}
                </div>
                <c:remove var="message" scope="session"/>
            </c:if>
            
            <form action="EditCustomerProfile" method="post">
                <div class="form-group">
                    <label for="name">Full Name:</label>
                    <input type="text" id="name" name="name" value="<%= customer.getName() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" value="<%= customer.getPassword() %>" required>
                </div>
                
                <button type="submit" class="btn"><i class="fas fa-save"></i> Update Profile</button>
            </form>
            
            <a href="dashboardCustomer.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>