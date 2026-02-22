<%-- 
    Document   : login
    Created on : May 5, 2025, 9:01:23 PM
    Author     : Lossini
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login | Car Sales System</title>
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
            
            .login-container {
                width: 100%;
                max-width: 500px;
                background: white;
                border-radius: 10px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.1);
                overflow: hidden;
                border-top: 5px solid var(--accent);
            }
            
            .login-header {
                background: linear-gradient(135deg, var(--primary) 0%, var(--carbon) 100%);
                color: white;
                padding: 2rem;
                text-align: center;
            }
            
            .login-header h1 {
                font-size: 2rem;
                margin-bottom: 0.5rem;
                display: flex;
                justify-content: center;
                align-items: center;
            }
            
            .login-header h1 i {
                margin-right: 15px;
                color: var(--accent);
            }
            
            .login-header p {
                opacity: 0.8;
                font-weight: 300;
            }
            
            .login-body {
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
                margin: 2rem 0;
            }
            
            .btn:hover {
                background-color: var(--accent);
                transform: translateY(-2px);
            }
            
            .btn i {
                margin-right: 10px;
            }
            
            .divider {
                display: flex;
                align-items: center;
                margin: 1.5rem 0;
                color: var(--secondary);
            }
            
            .divider::before,
            .divider::after {
                content: "";
                flex: 1;
                border-bottom: 1px solid var(--secondary);
            }
            
            .divider::before {
                margin-right: 1rem;
            }
            
            .divider::after {
                margin-left: 1rem;
            }
            
            .register-link {
                display: block;
                text-align: center;
                color: var(--primary);
                font-weight: 600;
                text-decoration: none;
                transition: color 0.3s;
                margin-top: 1rem;
            }
            
            .register-link:hover {
                color: var(--accent);
            }
            
            .register-link i {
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
        </style>
    </head>
    <body>
        <div class="login-container">
            <div class="login-header">
                <h1><i class="fas fa-car"></i> Car Sales System</h1>
                <p>Sign in to your account</p>
            </div>
            
            <div class="login-body">
                <% if (request.getParameter("error") != null) { %>
                    <div class="error-message">
                        <i class="fas fa-exclamation-circle"></i> Invalid login credentials. Please try again.
                    </div>
                <% } %>
                
                <form action="Login" method="post">
                    <div class="form-group">
                        <label for="username">Username</label>
                        <input type="text" id="username" name="username" placeholder="Enter your username" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" placeholder="Enter your password" required>
                    </div>
                    
                    <div class="form-group role-select">
                        <label for="role">Role</label>
                        <select id="role" name="role" required>
                            <option value="customer">Customer</option>
                            <option value="salesman">Salesman</option>
                            <option value="staff">Staff</option>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn"><i class="fas fa-sign-in-alt"></i> Login</button>
                </form>
                
                <div class="divider">OR</div>
                
                <a href="register.jsp" class="register-link">
                    <i class="fas fa-user-plus"></i> Create a new account
                </a>
            </div>
        </div>
    </body>
</html>
