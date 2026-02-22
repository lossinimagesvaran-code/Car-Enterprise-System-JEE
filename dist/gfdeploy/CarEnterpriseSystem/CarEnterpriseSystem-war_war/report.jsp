<%-- 
    Document   : report
    Created on : May 6, 2025, 12:27:37 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
    if (!"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<String, Object> report = (Map<String, Object>) request.getAttribute("report");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reports | Car Sales System</title>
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
                margin: 0 auto;
                padding: 2rem;
            }
            
            .report-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 2rem;
                padding-bottom: 1rem;
                border-bottom: 2px solid var(--secondary);
            }
            
            .report-title {
                font-size: 1.8rem;
                color: var(--primary);
                font-weight: 700;
                display: flex;
                align-items: center;
            }
            
            .report-title i {
                margin-right: 15px;
                color: var(--accent);
            }
            
            .action-buttons {
                display: flex;
                gap: 1rem;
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
                text-decoration: none;
            }
            
            .btn:hover {
                background-color: var(--accent);
            }
            
            .btn i {
                margin-right: 10px;
            }
            
            .report-section {
                background: white;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                padding: 1.5rem;
                margin-bottom: 2rem;
            }
            
            .report-section h3 {
                color: var(--primary);
                margin-bottom: 1.5rem;
                padding-bottom: 0.5rem;
                border-bottom: 1px solid var(--secondary);
                display: flex;
                align-items: center;
            }
            
            .report-section h3 i {
                margin-right: 12px;
                color: var(--accent);
            }
            
            .report-list {
                list-style: none;
            }
            
            .report-list li {
                padding: 0.75rem 0;
                border-bottom: 1px dashed var(--secondary);
                display: flex;
                justify-content: space-between;
            }
            
            .report-list li:last-child {
                border-bottom: none;
            }
            
            .metric-value {
                font-weight: 700;
                color: var(--primary);
            }
            
            .metric-label {
                display: flex;
                align-items: center;
            }
            
            .metric-label i {
                margin-right: 10px;
                color: var(--secondary);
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
        </style>
    </head>
    <body>
        <div class="container">
            <div class="report-header">
                <h1 class="report-title"><i class="fas fa-chart-bar"></i> System Reports</h1>
            </div>
            
            <div class="report-section">
                <h3><i class="fas fa-user-tie"></i> Total Sales by Salesman</h3>
                <ul class="report-list">
                    <% Map<String, Integer> salesPerSalesman = (Map<String, Integer>) report.get("salesPerSalesman"); 
                       for (Map.Entry<String, Integer> entry : salesPerSalesman.entrySet()) { %>
                        <li>
                            <span class="metric-label"><i class="fas fa-user"></i> <%= entry.getKey() %></span>
                            <span class="metric-value"><%= entry.getValue() %> sales</span>
                        </li>
                    <% } %>
                </ul>
            </div>
            
            <div class="report-section">
                <h3><i class="fas fa-car"></i> Car Status Counts</h3>
                <ul class="report-list">
                    <% Map<String, Long> carStatusCounts = (Map<String, Long>) report.get("carStatusCounts"); 
                       for (Map.Entry<String, Long> entry : carStatusCounts.entrySet()) { %>
                        <li>
                            <span class="metric-label"><i class="fas fa-tag"></i> <%= entry.getKey() %></span>
                            <span class="metric-value"><%= entry.getValue() %> cars</span>
                        </li>
                    <% } %>
                </ul>
            </div>
            
            <div class="report-section">
                <h3><i class="fas fa-money-bill-wave"></i> Financial Summary</h3>
                <ul class="report-list">
                    <li>
                        <span class="metric-label"><i class="fas fa-wallet"></i> Total Payments</span>
                        <span class="metric-value">$<%= report.get("totalPayments") %></span>
                    </li>
                    <li>
                        <span class="metric-label"><i class="fas fa-star"></i> Average Customer Rating</span>
                        <span class="metric-value"><%= report.get("averageRating") %> / 5</span>
                    </li>
                </ul>
            </div>
            
            <a href="dashboardStaff.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
