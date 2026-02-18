<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Profile</title>
    <style>
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .profile-info {
            margin-bottom: 20px;
        }
        .profile-info label {
            display: inline-block;
            width: 120px;
            font-weight: bold;
        }
        .profile-info p {
            display: inline-block;
            margin: 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Customer Profile</h1>
        
        <div class="profile-info">
            <label>Name:</label>
            <p><%= request.getAttribute("name") %></p>
        </div>
        <div class="profile-info">
            <label>Email:</label>
            <p><%= request.getAttribute("mail") %></p>
        </div>
        <div class="profile-info">
            <label>Age:</label>
            <p><%= request.getAttribute("age") %></p>
        </div>
        <div class="profile-info">
            <label>Gender:</label>
            <p><%= request.getAttribute("gender") %></p>
        </div>
        <div class="profile-info">
            <label>Phone Number:</label>
            <p><%= request.getAttribute("phoneNumber") %></p>
        </div>
        
        <a href="customerWelcome.jsp">Back to Home</a>
    </div>
</body>
</html>
