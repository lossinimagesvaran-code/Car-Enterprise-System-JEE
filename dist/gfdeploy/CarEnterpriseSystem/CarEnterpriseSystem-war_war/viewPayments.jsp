<%-- 
    Document   : viewPayments
    Created on : May 6, 2025, 12:12:34 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.carsalessystem.entity.Payment" %>
<%@ page session="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (!"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Payment> payments = (List<Payment>) request.getAttribute("paymentList");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Payment Records | Car Sales System</title>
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
            
            .container {
                max-width: 1200px;
                margin: 2rem auto;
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
        <div class="container">
            <div class="header">
                <h2><i class="fas fa-receipt"></i> Payment Records</h2>
            </div>
            
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Amount</th>
                        <th>Date</th>
                        <th>Sale ID</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Payment p : payments) { %>
                    <tr>
                        <td><%= p.getId() %></td>
                        <td>$<%= String.format("%,.2f", p.getAmount()) %></td>
                        <td><%= p.getPaymentDate() %></td>
                        <td><%= p.getSale() != null ? p.getSale().getId() : "N/A" %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <a href="dashboardStaff.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
