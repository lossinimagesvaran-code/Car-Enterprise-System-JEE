<%-- 
    Document   : editCar
    Created on : May 5, 2025, 11:59:31 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.carsalessystem.entity.Car" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("role") == null || !"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Car car = (Car) request.getAttribute("car");
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Edit Car | Car Sales System</title>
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
        input[type="number"],
        select {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid var(--secondary);
            border-radius: 4px;
            font-size: 1rem;
            transition: all 0.3s;
        }
        
        input:focus, select:focus {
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
        
        .back-link {
            display: inline-block;
            margin-top: 1.5rem;
            color: var(--primary);
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .back-link:hover {
            color: var(--accent);
        }
        
        .back-link i {
            margin-right: 0.5rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2><i class="fas fa-car"></i> Edit Car</h2>
        <form action="EditCar" method="post">
            <input type="hidden" name="id" value="<%= car.getId() %>">
            
            <div class="form-group">
                <label for="vin">VIN:</label>
                <input type="text" id="vin" name="vin" value="<%= car.getVin() %>" required>
            </div>
            
            <div class="form-group">
                <label for="model">Model:</label>
                <input type="text" id="model" name="model" value="<%= car.getModel() %>" required>
            </div>
            
            <div class="form-group">
                <label for="brand">Brand:</label>
                <input type="text" id="brand" name="brand" value="<%= car.getBrand() != null ? car.getBrand() : "" %>">
            </div>
            
            <div class="form-group">
                <label for="price">Price:</label>
                <input type="number" step="0.01" id="price" name="price" value="<%= car.getPrice() %>">
            </div>
            
            <div class="form-group">
                <label for="status">Status:</label>
                <select id="status" name="status">
                    <option value="available" <%= "available".equals(car.getStatus()) ? "selected" : "" %>>Available</option>
                    <option value="booked" <%= "booked".equals(car.getStatus()) ? "selected" : "" %>>Booked</option>
                    <option value="paid" <%= "paid".equals(car.getStatus()) ? "selected" : "" %>>Paid</option>
                    <option value="cancel" <%= "cancel".equals(car.getStatus()) ? "selected" : "" %>>Cancel</option>
                </select>
            </div>
            
            <button type="submit" class="btn">
                <i class="fas fa-save"></i> Update Car
            </button>
            <a href="ViewCar" class="back-link">
                <i class="fas fa-arrow-left"></i> Back to Car List
            </a>
        </form>
    </div>
</body>
</html>
