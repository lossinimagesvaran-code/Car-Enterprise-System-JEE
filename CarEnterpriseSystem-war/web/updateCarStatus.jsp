<%-- 
    Document   : updateCarStatus
    Created on : May 6, 2025, 1:04:09 AM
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
        <title>Update Car Status | Car Sales System</title>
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
                max-width: 800px;
                margin: 0 auto;
                background: white;
                padding: 2rem;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                border-top: 5px solid var(--accent);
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
            
            select {
                width: 100%;
                padding: 0.75rem 1rem;
                border: 1px solid var(--secondary);
                border-radius: 6px;
                font-size: 1rem;
                transition: all 0.3s;
                appearance: none;
                background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
                background-repeat: no-repeat;
                background-position: right 1rem center;
                background-size: 1em;
            }
            
            select:focus {
                border-color: var(--primary);
                outline: none;
                box-shadow: 0 0 0 3px rgba(26, 58, 110, 0.2);
            }
            
            .btn {
                background-color: var(--primary);
                color: white;
                border: none;
                padding: 0.75rem 1.5rem;
                border-radius: 6px;
                font-size: 1rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                display: inline-flex;
                align-items: center;
            }
            
            .btn:hover {
                background-color: var(--accent);
                transform: translateY(-2px);
            }
            
            .btn i {
                margin-right: 10px;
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
            
            .status-indicator {
                display: inline-block;
                padding: 0.25rem 0.5rem;
                border-radius: 4px;
                font-size: 0.85rem;
                font-weight: 600;
            }
            
            .status-available {
                background-color: rgba(40, 167, 69, 0.2);
                color: var(--success);
            }
            
            .status-booked {
                background-color: rgba(255, 193, 7, 0.2);
                color: #d69e00;
            }
            
            .status-paid {
                background-color: rgba(23, 162, 184, 0.2);
                color: #17a2b8;
            }
            
            .status-cancel {
                background-color: rgba(214, 45, 31, 0.2);
                color: var(--accent);
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2><i class="fas fa-car-side"></i> Update Car Status</h2>
            
            <form action="UpdateCarStatus" method="post">
                <div class="form-group">
                    <label for="carId">Select Car:</label>
                    <select id="carId" name="carId" required>
                        <%
                            for (Car car : carList) {
                                String statusClass = "status-" + car.getStatus().toLowerCase();
                        %>
                        <option value="<%= car.getId() %>">
                            <%= car.getModel() %> - <%= car.getBrand() %> 
                            <span class="status-indicator <%= statusClass %>">(<%= car.getStatus() %>)</span>
                        </option>
                        <%
                            }
                        %>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="status">New Status:</label>
                    <select id="status" name="status" required>
                        <option value="available">Available</option>
                        <option value="booked">Booked</option>
                        <option value="paid">Paid</option>
                        <option value="cancel">Cancel</option>
                    </select>
                </div>
                
                <button type="submit" class="btn"><i class="fas fa-sync-alt"></i> Update Status</button>
            </form>
            
            <a href="dashboardSalesman.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
