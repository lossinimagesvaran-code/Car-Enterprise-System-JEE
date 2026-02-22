<%-- 
    Document   : viewSalesman
    Created on : May 5, 2025, 10:42:26 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.carsalessystem.entity.Salesman" %>
<%@ page session="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (session.getAttribute("role") == null || !"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Salesman> salesmanList = (List<Salesman>) request.getAttribute("salesmanList");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Salesmen Management | Car Sales System</title>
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
                transform: translateY(-2px);
            }
            
            .btn i {
                margin-right: 8px;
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
            
            .action-btn {
                padding: 0.5rem 1rem;
                border-radius: 4px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                border: none;
                font-size: 0.9rem;
                display: inline-flex;
                align-items: center;
            }
            
            .edit-btn {
                background-color: #17a2b8;
                color: white;
                margin-right: 0.5rem;
            }
            
            .edit-btn:hover {
                background-color: #138496;
                transform: translateY(-2px);
            }
            
            .delete-btn {
                background-color: var(--accent);
                color: white;
            }
            
            .delete-btn:hover {
                background-color: #c82333;
                transform: translateY(-2px);
            }
            
            .action-btn i {
                margin-right: 5px;
                font-size: 0.9rem;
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
                <h2><i class="fas fa-user-tie"></i> Salesmen Management</h2>
                <a href="addSalesman.jsp" class="btn"><i class="fas fa-plus"></i> Add New Salesman</a>
            </div>
            
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Username</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Salesman s : salesmanList) { %>
                    <tr>
                        <td><%= s.getId() %></td>
                        <td><%= s.getName() %></td>
                        <td><%= s.getUsername() %></td>
                        <td>
                            <form action="EditSalesman" method="get" style="display:inline;">
                                <input type="hidden" name="id" value="<%= s.getId() %>">
                                <button type="submit" class="action-btn edit-btn"><i class="fas fa-edit"></i> Edit</button>
                            </form>
                            <form action="DeleteSalesman" method="post" style="display:inline;">
                                <input type="hidden" name="id" value="<%= s.getId() %>">
                                <button type="submit" class="action-btn delete-btn"><i class="fas fa-trash-alt"></i> Delete</button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <a href="dashboardStaff.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
