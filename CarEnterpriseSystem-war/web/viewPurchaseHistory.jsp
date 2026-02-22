<%-- 
    Document   : viewPurchaseHistory
    Created on : May 6, 2025, 1:43:16 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.carsalessystem.entity.Sale"%>
<%@page import="com.carsalessystem.entity.Customer"%>
<%@page import="javax.naming.InitialContext"%>
<%@page import="com.carsalessystem.session.SaleFacade"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    InitialContext ctx = new InitialContext();
    SaleFacade saleFacade = (SaleFacade) ctx.lookup("java:global/CarEnterpriseSystem/CarEnterpriseSystem-ejb/SaleFacade");

    Customer customer = (Customer) session.getAttribute("loggedInCustomer");
    List<Sale> purchases = saleFacade.findSalesByCustomer(customer);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Purchase History | Car Sales System</title>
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
                max-width: 1200px;
                margin: 3rem auto;
                padding: 0 2rem;
            }
            
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 2rem;
                padding-bottom: 1rem;
                border-bottom: 2px solid var(--secondary);
            }
            
            h2 {
                color: var(--primary);
                font-size: 1.8rem;
                display: flex;
                align-items: center;
            }
            
            h2 i {
                margin-right: 15px;
                color: var(--accent);
            }
            
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 1.5rem;
                box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            }
            
            th, td {
                padding: 1rem;
                text-align: left;
                border-bottom: 1px solid var(--chrome);
            }
            
            th {
                background-color: var(--primary);
                color: white;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 0.5px;
            }
            
            tr:nth-child(even) {
                background-color: rgba(0,0,0,0.02);
            }
            
            tr:hover {
                background-color: rgba(0,0,0,0.05);
            }
            
            .status-pending {
                color: #ffc107;
                font-weight: 600;
            }
            
            .status-completed {
                color: var(--success);
                font-weight: 600;
            }
            
            .status-cancelled {
                color: var(--accent);
                font-weight: 600;
            }
            
            .back-link {
                display: inline-flex;
                align-items: center;
                margin-top: 1.5rem;
                color: var(--primary);
                text-decoration: none;
                font-weight: 600;
                transition: all 0.3s;
                padding: 0.5rem 1rem;
                border-radius: 4px;
                background-color: var(--chrome);
            }
            
            .back-link:hover {
                color: var(--accent);
                transform: translateX(-5px);
                background-color: rgba(214, 45, 31, 0.1);
            }
            
            .back-link i {
                margin-right: 0.5rem;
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
            <div class="header">
                <h2><i class="fas fa-history"></i> Your Purchase History</h2>
            </div>
            
            <table>
                <thead>
                    <tr>
                        <th>Car</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Salesman</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Sale sale : purchases) { %>
                    <tr>
                        <td><%= sale.getCar().getModel() %></td>
                        <td><%= sale.getDate() %></td>
                        <td class="status-<%= sale.getStatus().toLowerCase() %>"><%= sale.getStatus() %></td>
                        <td><%= sale.getSalesman().getName() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <a href="dashboardCustomer.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
