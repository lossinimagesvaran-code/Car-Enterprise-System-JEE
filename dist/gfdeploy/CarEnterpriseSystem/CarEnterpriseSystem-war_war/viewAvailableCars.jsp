<%-- 
    Document   : viewAvailableCars
    Created on : May 6, 2025, 12:51:50 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.carsalessystem.entity.Car" %>
<%@ page session="true" %>
<%
    if (!"salesman".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Car> carList = (List<Car>) request.getAttribute("carList");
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
            
            .status-badge {
                display: inline-block;
                padding: 0.25rem 0.75rem;
                border-radius: 20px;
                font-size: 0.85rem;
                font-weight: 600;
            }
            
            .available {
                background-color: rgba(40, 167, 69, 0.2);
                color: var(--success);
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
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <h2><i class="fas fa-car"></i> Available Cars</h2>
            </div>
            
            <table class="car-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Model</th>
                        <th>Brand</th>
                        <th>Price</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Car car : carList) {
                            if ("available".equalsIgnoreCase(car.getStatus())) {
                    %>
                    <tr>
                        <td><%= car.getId() %></td>
                        <td><%= car.getModel() %></td>
                        <td><%= car.getBrand() %></td>
                        <td class="price">$<%= String.format("%,.2f", car.getPrice()) %></td>
                        <td><span class="status-badge available">Available</span></td>
                    </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>
            
            <a href="dashboardSalesman.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
