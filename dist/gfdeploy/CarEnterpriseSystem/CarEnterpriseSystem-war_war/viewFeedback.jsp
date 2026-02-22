<%-- 
    Document   : viewFeedback
    Created on : May 6, 2025, 12:14:26 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.carsalessystem.entity.Feedback" %>
<%@ page session="true" %>
<%
    if (!"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Feedback> feedbackList = (List<Feedback>) request.getAttribute("feedbackList");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Feedback | Car Sales System</title>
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
                --warning: #ffc107;
                --info: #17a2b8;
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
            
            .filters {
                margin-bottom: 1.5rem;
                display: flex;
                justify-content: flex-end;
            }
            
            .sentiment-filter {
                display: flex;
                align-items: center;
                gap: 10px;
            }
            
            .sentiment-filter label {
                margin-bottom: 0;
                font-weight: 600;
                color: var(--primary);
            }
            
            .sentiment-filter select {
                padding: 0.5rem;
                border-radius: 4px;
                border: 1px solid var(--secondary);
            }
            
            .feedback-table {
                width: 100%;
                border-collapse: collapse;
                background: white;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                border-radius: 8px;
                overflow: hidden;
            }
            
            .feedback-table th {
                background: linear-gradient(135deg, var(--primary) 0%, var(--carbon) 100%);
                color: white;
                padding: 1rem;
                text-align: left;
                font-weight: 600;
            }
            
            .feedback-table td {
                padding: 1rem;
                border-bottom: 1px solid var(--chrome);
            }
            
            .feedback-table tr:last-child td {
                border-bottom: none;
            }
            
            .feedback-table tr:hover {
                background-color: rgba(26, 58, 110, 0.05);
            }
            
            .rating {
                display: flex;
                align-items: center;
            }
            
            .rating-stars {
                color: var(--warning);
                margin-left: 10px;
            }
            
            .comment {
                max-width: 400px;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
            }
            
            .sentiment-positive {
                color: var(--success);
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            
            .sentiment-negative {
                color: var(--accent);
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            
            .sentiment-neutral {
                color: var(--warning);
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 8px;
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
            <div class="header">
                <h2><i class="fas fa-comments"></i> Customer Feedback</h2>
            </div>
            
            <div class="filters">
                <form method="get" action="ViewFeedback" class="sentiment-filter">
                    <label for="sentiment">Filter by sentiment:</label>
                    <select id="sentiment" name="sentiment" onchange="this.form.submit()">
                        <option value="">All Feedback</option>
                        <option value="Positive" <%= "Positive".equals(request.getParameter("sentiment")) ? "selected" : "" %>>Positive</option>
                        <option value="Negative" <%= "Negative".equals(request.getParameter("sentiment")) ? "selected" : "" %>>Negative</option>
                        <option value="Neutral" <%= "Neutral".equals(request.getParameter("sentiment")) ? "selected" : "" %>>Neutral</option>
                    </select>
                </form>
            </div>
            
            <table class="feedback-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Comment</th>
                        <th>Rating</th>
                        <th>Sentiment</th>
                        <th>Customer</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Feedback f : feedbackList) { %>
                    <tr>
                        <td><%= f.getId() %></td>
                        <td class="comment" title="<%= f.getContent() %>"><%= f.getContent() %></td>
                        <td class="rating">
                            <%= f.getRating() %>
                            <div class="rating-stars">
                                <% for (int i = 0; i < f.getRating(); i++) { %>
                                    <i class="fas fa-star"></i>
                                <% } %>
                                <% for (int i = f.getRating(); i < 5; i++) { %>
                                    <i class="far fa-star"></i>
                                <% } %>
                            </div>
                        </td>
                        <td>
                            <% 
                                String sentiment = f.getSentiment() != null ? f.getSentiment() : "Neutral";
                                String sentimentClass = "";
                                if ("Positive".equals(sentiment)) {
                                    sentimentClass = "sentiment-positive";
                                } else if ("Negative".equals(sentiment)) {
                                    sentimentClass = "sentiment-negative";
                                } else {
                                    sentimentClass = "sentiment-neutral";
                                }
                            %>
                            <span class="<%= sentimentClass %>">
                                <i class="<%= 
                                    "Positive".equals(sentiment) ? "fas fa-smile" : 
                                    "Negative".equals(sentiment) ? "fas fa-frown" : "fas fa-meh" 
                                %>"></i>
                                <%= sentiment %>
                            </span>
                        </td>
                        <td><%= f.getCustomer() != null ? f.getCustomer().getUsername() : "N/A" %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <a href="dashboardStaff.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>