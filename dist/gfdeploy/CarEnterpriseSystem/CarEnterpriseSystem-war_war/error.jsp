<%-- 
    Document   : error
    Created on : May 7, 2025, 12:33:32 AM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page isErrorPage="true" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error | Car Sales System</title>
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
            }
            
            .error-container {
                max-width: 800px;
                margin: 5rem auto;
                padding: 2rem;
                background: white;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                text-align: center;
                border-left: 5px solid var(--accent);
            }
            
            h1 {
                color: var(--accent);
                margin-bottom: 1.5rem;
                display: flex;
                justify-content: center;
                align-items: center;
            }
            
            h1 i {
                margin-right: 15px;
                font-size: 2rem;
            }
            
            .error-message {
                color: var(--dark);
                margin-bottom: 2rem;
                font-size: 1.1rem;
                padding: 1rem;
                background-color: rgba(214, 45, 31, 0.1);
                border-radius: 6px;
            }
            
            .stack-trace {
                text-align: left;
                background-color: #f8f9fa;
                padding: 1.5rem;
                border-radius: 6px;
                margin-top: 2rem;
                font-family: monospace;
                white-space: pre-wrap;
                display: none;
                border: 1px solid var(--secondary);
                overflow-x: auto;
            }
            
            .show-details {
                color: var(--primary);
                cursor: pointer;
                margin-top: 1rem;
                display: inline-flex;
                align-items: center;
                font-weight: 600;
                transition: color 0.3s;
            }
            
            .show-details:hover {
                color: var(--accent);
            }
            
            .show-details i {
                margin-right: 8px;
            }
            
            .action-links {
                margin-top: 2rem;
                display: flex;
                justify-content: center;
                gap: 1.5rem;
            }
            
            .action-links a {
                color: white;
                background-color: var(--primary);
                padding: 0.75rem 1.5rem;
                border-radius: 4px;
                text-decoration: none;
                font-weight: 600;
                transition: background-color 0.3s;
                display: inline-flex;
                align-items: center;
            }
            
            .action-links a:hover {
                background-color: var(--accent);
            }
            
            .action-links a i {
                margin-right: 8px;
            }
        </style>
    </head>
    <body>
        <div class="error-container">
            <h1><i class="fas fa-exclamation-triangle"></i> Oops! Something went wrong</h1>
            
            <div class="error-message">
                <%
                    String errorMessage = (String) request.getAttribute("errorMessage");
                    if (errorMessage == null || errorMessage.isEmpty()) {
                        errorMessage = "An unexpected error occurred. Please try again later.";
                    }
                %>
                <p><%= errorMessage %></p>
            </div>
            
            <% if (exception != null) { %>
                <a href="#" class="show-details" onclick="toggleStackTrace()">
                    <i class="fas fa-info-circle"></i> Show technical details
                </a>
                <div id="stackTrace" class="stack-trace">
                    <strong>Error:</strong> <%= exception.toString() %><br><br>
                    <strong>Stack Trace:</strong><br>
                    <%
                        java.io.StringWriter sw = new java.io.StringWriter();
                        java.io.PrintWriter pw = new java.io.PrintWriter(sw);
                        exception.printStackTrace(pw);
                        out.println(sw.toString());
                    %>
                </div>
            <% } %>
            
            <div class="action-links">
                <a href="dashboardStaff.jsp"><i class="fas fa-tachometer-alt"></i> Return to Dashboard</a>
                <a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Login Page</a>
            </div>
        </div>
        
        <script>
            function toggleStackTrace() {
                var trace = document.getElementById("stackTrace");
                var link = document.querySelector(".show-details");
                if (trace.style.display === "none") {
                    trace.style.display = "block";
                    link.innerHTML = '<i class="fas fa-info-circle"></i> Hide technical details';
                } else {
                    trace.style.display = "none";
                    link.innerHTML = '<i class="fas fa-info-circle"></i> Show technical details';
                }
            }
        </script>
    </body>
</html>
