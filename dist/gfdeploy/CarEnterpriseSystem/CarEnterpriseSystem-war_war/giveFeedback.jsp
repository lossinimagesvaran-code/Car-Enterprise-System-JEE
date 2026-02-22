<%-- 
    Document   : giveFeedback
    Created on : May 6, 2025, 1:39:18 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.carsalessystem.entity.Sale" %>
<%@ page import="com.carsalessystem.entity.Customer" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    Customer customer = (Customer) session.getAttribute("loggedInCustomer");
    if (customer == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Sale> sales = (List<Sale>) request.getAttribute("sales");
    if (sales == null) {
        response.sendRedirect("GiveFeedback");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Give Feedback | Car Sales System</title>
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
            
            select, textarea {
                width: 100%;
                padding: 0.75rem;
                border: 1px solid var(--secondary);
                border-radius: 4px;
                font-size: 1rem;
                transition: border 0.3s;
            }
            
            select:focus, textarea:focus {
                border-color: var(--primary);
                outline: none;
                box-shadow: 0 0 0 2px rgba(26, 58, 110, 0.2);
            }
            
            textarea {
                min-height: 150px;
                resize: vertical;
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
                display: inline-flex;
                align-items: center;
            }
            
            .btn:hover {
                background-color: var(--accent);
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
            
            .purchase-select {
                width: 100%;
                padding: 0.75rem;
                border: 1px solid var(--secondary);
                border-radius: 4px;
                background-color: white;
                font-size: 1rem;
            }
            
            .rating-container {
                display: flex;
                align-items: center;
                gap: 1rem;
            }
            
            .rating-select {
                padding: 0.5rem;
                border: 1px solid var(--secondary);
                border-radius: 4px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <c:if test="${not empty error}">
            <div class="alert alert-danger" style="margin-bottom: 20px;">
                <i class="fas fa-exclamation-circle"></i> ${error}
            </div>
            </c:if>
            <h2><i class="fas fa-comment-alt"></i> Submit Feedback</h2>
            <form action="GiveFeedback" method="post">
                <div class="form-group">
                    <label for="saleId">Select Purchase:</label>
                    <select id="saleId" name="saleId" class="purchase-select" required>
                        <% for (Sale s : sales) { %>
                            <option value="<%= s.getId() %>">Sale #<%= s.getId() %> - <%= s.getCar().getModel() %></option>
                        <% } %>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="feedback">Feedback:</label>
                    <textarea id="feedback" name="feedback" required></textarea>
                </div>
                
                <div class="form-group">
                    <label>Rating:</label>
                    <div class="rating-container">
                        <select id="rating" name="rating" class="rating-select" required>
                            <option value="1">1 - Poor</option>
                            <option value="2">2 - Fair</option>
                            <option value="3" selected>3 - Good</option>
                            <option value="4">4 - Very Good</option>
                            <option value="5">5 - Excellent</option>
                        </select>
                        <div class="rating-stars">
                            <i class="fas fa-star" style="color: gold;"></i>
                            <i class="fas fa-star" style="color: gold;"></i>
                            <i class="fas fa-star" style="color: gold;"></i>
                            <i class="fas fa-star" style="color: gold;"></i>
                            <i class="fas fa-star" style="color: gold;"></i>
                        </div>
                    </div>
                </div>
                
                <button type="submit" class="btn"><i class="fas fa-paper-plane"></i> Submit Feedback</button>
            </form>
            
            <a href="dashboardCustomer.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
