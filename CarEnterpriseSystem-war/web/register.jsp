<%-- 
    Document   : register
    Created on : May 6, 2025, 12:10:00 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register | Car Sales System</title>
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
                background: linear-gradient(135deg, rgba(26, 58, 110, 0.1) 0%, rgba(214, 45, 31, 0.05) 100%);
                min-height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 2rem;
            }
            
            .register-container {
                width: 100%;
                max-width: 600px;
                background: white;
                border-radius: 10px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.1);
                overflow: hidden;
                border-top: 5px solid var(--accent);
            }
            
            .register-header {
                background: linear-gradient(135deg, var(--primary) 0%, var(--carbon) 100%);
                color: white;
                padding: 2rem;
                text-align: center;
            }
            
            .register-header h1 {
                font-size: 2rem;
                margin-bottom: 0.5rem;
                display: flex;
                justify-content: center;
                align-items: center;
            }
            
            .register-header h1 i {
                margin-right: 15px;
                color: var(--accent);
            }
            
            .register-header p {
                opacity: 0.8;
                font-weight: 300;
            }
            
            .register-body {
                padding: 2rem;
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
            input[type="password"],
            select {
                width: 100%;
                padding: 0.75rem 1rem;
                border: 1px solid var(--secondary);
                border-radius: 6px;
                font-size: 1rem;
                transition: all 0.3s;
            }
            
            input[type="text"]:focus,
            input[type="password"]:focus,
            select:focus {
                border-color: var(--primary);
                outline: none;
                box-shadow: 0 0 0 3px rgba(26, 58, 110, 0.2);
            }
            
            .btn {
                width: 100%;
                background-color: var(--primary);
                color: white;
                border: none;
                padding: 1rem;
                border-radius: 6px;
                font-size: 1.1rem;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                display: flex;
                justify-content: center;
                align-items: center;
                margin: 2rem 0 1rem;
            }
            
            .btn:hover {
                background-color: var(--accent);
                transform: translateY(-2px);
            }
            
            .btn i {
                margin-right: 10px;
            }
            
            .login-link {
                display: block;
                text-align: center;
                color: var(--primary);
                font-weight: 600;
                text-decoration: none;
                transition: color 0.3s;
            }
            
            .login-link:hover {
                color: var(--accent);
            }
            
            .login-link i {
                margin-right: 8px;
            }
            
            .error-message {
                background-color: rgba(214, 45, 31, 0.1);
                color: var(--accent);
                padding: 1rem;
                border-radius: 6px;
                margin-bottom: 1.5rem;
                border-left: 4px solid var(--accent);
                display: flex;
                align-items: center;
            }
            
            .error-message i {
                margin-right: 10px;
            }
            
            .role-select {
                position: relative;
            }
            
            .role-select::after {
                content: "\f078";
                font-family: "Font Awesome 6 Free";
                font-weight: 900;
                position: absolute;
                top: 50%;
                right: 1rem;
                transform: translateY(-50%);
                pointer-events: none;
                color: var(--secondary);
            }
            
            select {
                appearance: none;
                padding-right: 2.5rem;
            }
            
            .password-hint {
                font-size: 0.85rem;
                color: var(--secondary);
                margin-top: 0.5rem;
            }
        </style>
    </head>
    <body>
        <div class="register-container">
            <div class="register-header">
                <h1><i class="fas fa-user-plus"></i> Create Account</h1>
                <p>Join our car sales community</p>
            </div>
            
            <div class="register-body">
                <% if (request.getParameter("error") != null) { %>
                    <div class="error-message">
                        <i class="fas fa-exclamation-circle"></i> Error: <%= request.getParameter("error") %>
                    </div>
                <% } %>
                
                <form name="registerForm" action="RegisterUser" method="post" onsubmit="return validateForm()">
                    <div class="form-group">
                        <label for="name">Full Name</label>
                        <input type="text" id="name" name="name" placeholder="Enter your full name" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="username">Username</label>
                        <input type="text" id="username" name="username" placeholder="Choose a username" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" placeholder="Create a password" required>
                        <p class="password-hint">Password must be at least 6 characters long</p>
                    </div>
                    
                    <div class="form-group role-select">
                        <label for="role">Role</label>
                        <select id="role" name="role" required>
                            <option value="customer">Customer</option>
                            <option value="salesman">Salesman</option>
                            <option value="staff">Staff</option>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn"><i class="fas fa-user-edit"></i> Register</button>
                </form>
                
                <a href="login.jsp" class="login-link">
                    <i class="fas fa-sign-in-alt"></i> Already have an account? Login here
                </a>
            </div>
        </div>
        
        <script>
            function validateForm() {
                const password = document.forms["registerForm"]["password"].value;
                if (password.length < 6) {
                    alert("Password must be at least 6 characters long.");
                    return false;
                }
                return true;
            }
        </script>
    </body>
</html>
