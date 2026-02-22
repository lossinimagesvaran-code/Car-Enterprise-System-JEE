<%-- 
    Document   : viewCustomer
    Created on : May 5, 2025, 11:34:23 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.carsalessystem.entity.Customer" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("role") == null || !"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Customer> customerList = (List<Customer>) request.getAttribute("customerList");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Management | Car Sales System</title>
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
            
            .btn-add {
                background-color: var(--success);
                color: white;
                padding: 0.75rem 1.5rem;
                border-radius: 6px;
                text-decoration: none;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                transition: all 0.3s;
            }
            
            .btn-add:hover {
                background-color: #218838;
                transform: translateY(-2px);
            }
            
            .btn-add i {
                margin-right: 10px;
            }
            
            .customer-table {
                width: 100%;
                border-collapse: collapse;
                background: white;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                border-radius: 8px;
                overflow: hidden;
            }
            
            .customer-table th {
                background: linear-gradient(135deg, var(--primary) 0%, var(--carbon) 100%);
                color: white;
                padding: 1rem;
                text-align: left;
                font-weight: 600;
            }
            
            .customer-table td {
                padding: 1rem;
                border-bottom: 1px solid var(--chrome);
            }
            
            .customer-table tr:last-child td {
                border-bottom: none;
            }
            
            .customer-table tr:hover {
                background-color: rgba(26, 58, 110, 0.05);
            }
            
            .action-btns {
                display: flex;
                gap: 0.5rem;
            }
            
            .btn-edit, .btn-delete {
                padding: 0.5rem 1rem;
                border-radius: 4px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                display: inline-flex;
                align-items: center;
                border: none;
            }
            
            .btn-edit {
                background-color: var(--warning);
                color: var(--dark);
            }
            
            .btn-delete {
                background-color: var(--accent);
                color: white;
            }
            
            .btn-edit:hover, .btn-delete:hover {
                transform: translateY(-2px);
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            
            .btn-edit i, .btn-delete i {
                margin-right: 8px;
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
                <h2><i class="fas fa-users"></i> Customer Management</h2>
                <a href="addCustomer.jsp" class="btn-add"><i class="fas fa-plus"></i> Add New Customer</a>
            </div>
            
            <table class="customer-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Username</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Customer c : customerList) { %>
                    <tr>
                        <td><%= c.getId() %></td>
                        <td><%= c.getName() %></td>
                        <td><%= c.getUsername() %></td>
                        <td>
                            <div class="action-btns">
                                <form action="EditCustomer" method="get" style="display:inline;">
                                    <input type="hidden" name="id" value="<%= c.getId() %>">
                                    <button type="submit" class="btn-edit"><i class="fas fa-edit"></i> Edit</button>
                                </form>
                                <form action="DeleteCustomer" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this customer?');">
                                    <input type="hidden" name="id" value="<%= c.getId() %>">
                                    <button type="submit" class="btn-delete"><i class="fas fa-trash-alt"></i> Delete</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
            <a href="dashboardStaff.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </body>
</html>
