<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import ="com.nit.bean.CustomerBean"%>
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
            color: #333;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .login-box input[type="text"],
        .login-box input[type="password"] {
            width: 100%;
            padding: 14px;
            margin-bottom: 18px;
            border: 2px solid #ffe0e0;
            border-radius: 10px;
            background-color: #fff6f6;
            font-size: 15px;
            transition: 0.3s ease;
        }

        .login-box input:focus {
            border-color: #d291bc;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(210, 145, 188, 0.4);
            outline: none;
        }

        .login-box button {
            width: 100%;
            padding: 14px;
            background: linear-gradient(to right, #d66efd, #845ec2);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 8px 18px rgba(132, 94, 194, 0.4);
            transition: all 0.3s ease;
        }

        .login-box button:hover {
            background: linear-gradient(to right, #845ec2, #d66efd);
            transform: scale(1.02);
        }

        .login-box .links {
            margin-top: 25px;
        }

        .login-box a {
            text-decoration: none;
            color: #6a0572;
            font-size: 14px;
            margin: 0 12px;
            transition: 0.3s ease;
        }

        .login-box a:hover {
            color: #3d004d;
            text-decoration: underline;
        }

        @media (max-width: 500px) {
            .login-box {
                padding: 35px 20px;
            }

            .login-box h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <div class="login-box">
        <div class="logo" aria-label="Lock icon">
            <!-- Inline SVG lock icon -->
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" aria-hidden="true" role="img" fill="currentColor">
                <path d="M12 17a1.5 1.5 0 1 0 0-3 1.5 1.5 0 0 0 0 3zm6-5h-1V8a5 5 0 0 0-10 0v4H6a2 2 0 0 0-2 2v6a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-6a2 2 0 0 0-2-2zM8 8a4 4 0 0 1 8 0v4H8V8zm10 10H6v-6h12v6z"/>
            </svg>
        </div>
<%   String msg=(String)request.getAttribute("msg");
      if(msg!=null)
      {
    	  %>
    	  
    	  <h1><%=msg %></h1>
    	  <% 
      }
    	  
%>
        <h2>Customer Login</h2>
            
        <form action="customer_login" method="post">
            <input type="text" name="username" placeholder="Enter Username" required>
            <input type="password" name="pword" placeholder="Enter Password" required>
            <button type="submit">Login</button>
        </form>

        <div class="links">
            <a href="Customer_register.jsp">New Registration</a> |
            <a href="home.jsp">Back to Home</a>
        </div>
    </div>
</body>
</html>
