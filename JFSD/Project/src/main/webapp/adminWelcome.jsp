<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome Admin</title>
    <style>
        /* Global Styles */
        .button-link {
            text-align: center;
            margin-top: 20px;
        }
        .button-link a {
            display: inline-block;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            margin: 10px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .button-link a:hover {
            background-color: #45a049;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 0;
        }
        .navbar {
            background-color: #333;
            overflow: hidden;
        }
        .navbar a {
            float: left;
            display: block;
            color: white;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
            font-size: 17px;
        }
        .navbar a:hover {
            background-color: #ddd;
            color: black;
        }
        .navbar-right {
            float: right;
        }
        .container {
            text-align: center;
            padding: 50px;
        }
        h2 {
            color: #333;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <a href="homepage.jsp">Home</a>
        <a href="ViewCustomersServlet">View Users</a> <!-- Link to view users -->
        <a href="adminManageUsers.jsp">Manage Users</a> <!-- Link to manage users -->
        <div class="navbar-right">
            <a href="#">Admin</a>
            <a href="AdminLogoutServlet">Logout</a>
        </div>
    </div>

    <!-- Content -->
    <div class="container">
        <h2>Welcome Admin</h2>
        <p>You are logged in as an administrator. What would you like to do?</p>
        
        <!-- Button links -->
        <div class="button-link">
            <a href="ViewCustomersServlet">View Users</a><br>
            <a href="adminManageUsers.jsp">Manage Users</a>
        </div>
    </div> 
</body>
</html>
