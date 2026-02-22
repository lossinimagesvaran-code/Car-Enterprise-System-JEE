<%-- 
    Document   : approveSalesman
    Created on : May 8, 2025, 6:59:11 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    if (!"staff".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Approve Salesmen | Car Sales System</title>
    <style>
        /* Add your existing styles here */
        .search-form {
            margin: 20px 0;
            display: flex;
            gap: 10px;
        }
        .search-form input {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            flex-grow: 1;
        }
        .search-form button {
            padding: 8px 15px;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .action-btn {
            padding: 5px 10px;
            margin: 0 5px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .approve-btn {
            background-color: var(--success);
            color: white;
        }
        .reject-btn {
            background-color: var(--accent);
            color: white;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="dashboardStaff.jsp" class="logo">
            <i class="fas fa-car"></i> Car Sales System
        </a>
        <ul class="nav-links">
            <li><a href="dashboardStaff.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
            <li><a href="ViewAllSalesmen"><i class="fas fa-user-tie"></i> Salesmen</a></li>
            <li><a href="ViewAllCustomers"><i class="fas fa-users"></i> Customers</a></li>
            <li><a href="ViewAllCars"><i class="fas fa-car"></i> Cars</a></li>
            <li><a href="Logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </nav>

    <div class="container">
        <h2><i class="fas fa-user-check"></i> Approve Salesmen</h2>
        
        <form class="search-form" action="SearchSalesman" method="POST">
            <input type="text" name="keyword" placeholder="Search salesmen...">
            <button type="submit"><i class="fas fa-search"></i> Search</button>
        </form>
        
        <table class="sales-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Name</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${salesmanList}" var="salesman">
                    <tr>
                        <td>${salesman.id}</td>
                        <td>${salesman.username}</td>
                        <td>${salesman.name}</td>
                        <td>
                            <span class="status-badge status-${salesman.status}">
                                ${salesman.status}
                            </span>
                        </td>
                        <td>
                            <c:if test="${salesman.status eq 'pending'}">
                                <form action="ApproveSalesman" method="POST" style="display: inline;">
                                    <input type="hidden" name="id" value="${salesman.id}">
                                    <button type="submit" class="action-btn approve-btn">
                                        <i class="fas fa-check"></i> Approve
                                    </button>
                                </form>
                            </c:if>
                            <a href="EditSalesman?id=${salesman.id}" class="action-link">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                            <a href="DeleteSalesman?id=${salesman.id}" class="action-link" 
                               onclick="return confirm('Are you sure you want to delete this salesman?')">
                                <i class="fas fa-trash"></i> Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
