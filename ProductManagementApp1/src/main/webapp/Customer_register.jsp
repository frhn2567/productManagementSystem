<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Registration</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&family=Roboto&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background: #fff;
            padding: 40px 35px;
            border-radius: 15px;
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.2);
            max-width: 550px;
            width: 100%;
            animation: slideIn 0.5s ease-out;
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-size: 28px;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            color: #444;
            font-size: 15px;
            font-weight: 500;
        }

        input[type="text"],
        input[type="password"],
        input[type="email"] {
            width: 100%;
            padding: 12px 14px;
            font-size: 14px;
            border: 2px solid #ddd;
            border-radius: 8px;
            background-color: #f9f9f9;
            transition: all 0.3s ease;
            font-family: 'Roboto', sans-serif;
        }

        input:focus {
            border-color: #667eea;
            background-color: #fff;
            outline: none;
            box-shadow: 0 0 6px rgba(102, 126, 234, 0.4);
        }

        input[type="submit"] {
            background: linear-gradient(to right, #ff6a00, #ee0979);
            color: #fff;
            border: none;
            padding: 14px;
            width: 100%;
            font-size: 16px;
            font-weight: bold;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s ease;
            letter-spacing: 1px;
        }

        input[type="submit"]:hover {
            background: linear-gradient(to right, #ee0979, #ff6a00);
        }

        /* Extra touch: color accent borders for inputs */
        .form-group:nth-child(odd) input {
            border-left: 5px solid #667eea;
        }

        .form-group:nth-child(even) input {
            border-left: 5px solid #ee0979;
        }

        @media screen and (max-width: 600px) {
            .container {
                padding: 25px;
            }
            h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Registration Form</h1>
    <form action="CustomerRegister" method="post">

        <div class="form-group">
            <label for="username">User Name</label>
            <input type="text" name="username" id="username" placeholder="Enter username" required>
        </div>

        <div class="form-group">
            <label for="pword">Password</label>
            <input type="password" name="pword" id="pword" placeholder="Enter password" required>
        </div>

        <div class="form-group">
            <label for="fName">First Name</label>
            <input type="text" name="fName" id="fName" placeholder="Enter Firstname" required>
        </div>

        <div class="form-group">
            <label for="lName">Last Name</label>
            <input type="text" name="lName" id="lName" placeholder="Enter Lastname" required>
        </div>

        <div class="form-group">
            <label for="mailId">Email</label>
            <input type="email" name="mailId" id="mailId" placeholder="Enter Email ID" required>
        </div>

        <div class="form-group">
            <label for="mobile">Mobile</label>
            <input type="text" name="mobile" id="mobile" placeholder="Enter Mobile Number" required>
        </div>

        <input type="submit" value="Register">
    </form>
</div>

</body>
</html>
