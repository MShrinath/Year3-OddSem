<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Registration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('images/customerr.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .registration-container {
            width: 400px;
            background-color: rgba(255, 255, 255, 0.8); /* Transparent white background */
            padding: 20px;
            border-radius: 8px; /* Slightly larger border radius for a softer look */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Slightly stronger shadow */
            text-align: center; /* Center the text */
        }
        .registration-container h2 {
            color: #333;
            margin-bottom: 20px;
        }
        .registration-container input[type="text"],
        .registration-container input[type="password"],
        .registration-container input[type="number"],
        .registration-container input[type="tel"] {
            width: calc(100% - 24px); /* Adjust width to account for padding */
            padding: 12px 20px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .registration-container input[type="submit"] {
            background-color: #2196F3; /* Blue color */
            color: white;
            padding: 14px 20px;
            margin: 8px 0;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
        }
        .registration-container input[type="submit"]:hover {
            background-color: #1976D2; /* Slightly darker blue for hover effect */
        }
        .login-link {
            margin-top: 10px;
        }
        .login-link a {
            color: #2196F3; /* Blue color */
            text-decoration: none;
        }
        .login-link a:hover {
            text-decoration: underline;
        }
        .gender-group {
            text-align: left; /* Align the gender options to the left */
            margin: 15px 0; /* Margin for spacing */
        }
        .gender-group label {
            margin-left: 10px; /* Space between radio buttons and label */
            margin-right: 20px; /* Space between the options */
            display: inline-flex; /* Align items horizontally */
            align-items: center; /* Center items vertically */
        }
        .gender-group input[type="radio"] {
            margin-right: 5px; /* Space between radio button and text */
        }
    </style>
</head>
<body>
    <div class="registration-container">
        <h2>Customer Registration</h2>
        
        <!-- Registration form -->
        <form action="CustomerRegistrationServlet" method="post">
            <input type="text" name="name" placeholder="Full Name" required><br>
            <input type="text" name="mail" placeholder="Email" required><br>
            <input type="password" name="password" placeholder="Password" required><br>
            <input type="number" name="age" placeholder="Age" required><br>
            <div class="gender-group">
                <span>Gender:</span>
                <label><input type="radio" name="gender" value="Male" id="male"> Male</label>
                <label><input type="radio" name="gender" value="Female" id="female"> Female</label>
            </div>
            <input type="text" name="username" placeholder="Username" required><br>
            <input type="tel" name="phone_number" placeholder="Phone Number" required><br>
            <input type="submit" value="Register">
        </form>
        
        <!-- Login link -->
        <div class="login-link">
            <p>Already have an account? <a href="customerlogin.jsp">Login here</a></p>
        </div>
    </div>
</body>
</html>
