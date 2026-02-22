<%-- 
    Document   : addCustomer
    Created on : May 5, 2025, 11:37:08 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    if (session.getAttribute("role") == null || !"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Customer | Car Sales System</title>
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
                transition: background-color 0.3s;
            }
            
            .btn:hover {
                background-color: var(--accent);
            }
            
            .back-link {
                display: inline-block;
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
        </style>
    </head>
    <body>
        <div class="container">
            <h2><i class="fas fa-user-plus"></i> Add New Customer</h2>
            <form action="AddCustomer" method="post">
                <div class="form-group">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" required>
                </div>
                
                <div class="form-group">
                    <label for="username">Username:</label>
                    <input type="text" id="username" name="username" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" required>
                </div>
                
                <button type="submit" class="btn"><i class="fas fa-save"></i> Add Customer</button>
            </form>
            
            <a href="ViewCustomer" class="back-link"><i class="fas fa-arrow-left"></i> Back to Customer List</a>
        </div>
    </body>
</html>
