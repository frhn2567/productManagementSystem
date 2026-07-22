<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.nit.bean.CustomerBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Customer Login</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Raleway:wght@300;400;600&display=swap" rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Raleway', sans-serif;
            background: linear-gradient(to right, #ffecd2, #fcb69f, #ff9a9e);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-box {
            background: linear-gradient(135deg, #ffe9e3, #f8cdda, #d5aaff);
            padding: 45px 35px;
            border-radius: 18px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
            width: 100%;
            max-width: 430px;
            text-align: center;
            animation: fadeInUp 0.9s ease;
            backdrop-filter: blur(10px);
            position: relative;
            transition: transform 0.3s ease;
        }

        .login-box:hover {
            transform: translateY(-5px);
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .login-box .logo {
            margin-bottom: 20px;
        }

        /* Style the SVG lock icon */
        .login-box .logo svg {
            width: 90px;
            height: 90px;
            fill: #845ec2;
            filter: drop-shadow(0 2px 4px rgba(0,0,0,0.15));
            border-radius: 16px;
            background: #f3e8ff;
            padding: 15px;
        }

        .login-box h2 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            color: #4CAF50; /* Green for success */
        }

        .login-box h3 {
            font-size: 22px;
            color: #333;
            margin-bottom: 30px;
            font-weight: 500;
        }

        .login-box button {
            background: linear-gradient(to right, #845ec2, #d66efd);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 14px 30px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 8px 18px rgba(132, 94, 194, 0.4);
            transition: all 0.3s ease;
        }

        .login-box button:hover {
            background: linear-gradient(to right, #d66efd, #845ec2);
            transform: scale(1.05);
        }

        @media (max-width: 500px) {
            .login-box {
                padding: 35px 20px;
            }

            .login-box h2 {
                font-size: 24px;
            }

            .login-box h3 {
                font-size: 18px;
            }

            .login-box button {
                width: 100%;
                padding: 14px;
            }
        }
    </style>
</head>
<body>
    <div class="login-box" role="main" aria-label="Login success confirmation">
        <div class="logo" aria-label="Unlock icon">
    <!-- Inline SVG unlock icon -->
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" aria-hidden="true" role="img" fill="currentColor">
        <path d="M17 8V7a5 5 0 0 0-10 0h2a3 3 0 0 1 6 0v1h-7a2 2 0 0 0-2 2v7a2 2 0 0 0 2 2h9a2 2 0 0 0 2-2v-7a2 2 0 0 0-2-2h-2zm-1 7h-6v-3h6v3z"/>
    </svg>
</div>

        <%
            CustomerBean cb = (CustomerBean) request.getAttribute("Cbean");
        %>

        <h2>Login Successful!</h2>
        
        <h3>Welcome, <%= cb.getUsername() %> 👋</h3>

        <form action="dashboard.jsp" method="get" aria-label="Go to dashboard">
            <button type="submit">Go to Dashboard</button>
        </form>
    </div>
</body>
</html>
