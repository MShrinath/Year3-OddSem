<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Manage Users</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <style>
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
            margin-top: 20px;
            padding: 20px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }
        h2 {
            color: #3498db;
            margin-bottom: 20px;
        }
        .btn-container {
            margin-top: 20px;
        }
        .btn {
            padding: 15px 40px;
            margin: 10px;
            font-size: 18px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .btn-primary {
            background-color: #4CAF50;
            border: none;
            color: white;
        }
        .btn-primary:hover {
            background-color: #45a049;
        }
        .btn-secondary {
            background-color: #3498db;
            border: none;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #2980b9;
        }
        .btn-danger {
            background-color: #f44336;
            border: none;
            color: white;
        }
        .btn-danger:hover {
            background-color: #e53935;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <a href="homepage.jsp">Home</a>
        <a href="ViewCustomersServlet">View Users</a>
        <a href="#">Create Customer</a> <!-- Link to create customer form -->
        <div class="navbar-right">
            <a href="#">Admin</a>
            <a href="AdminLogoutServlet">Logout</a>
        </div>
    </div>

    <!-- Content -->
    <div class="container">
        <h2>Admin Manage Users</h2>

        <!-- Buttons for CRUD Operations -->
        <div class="btn-container">
            <a href="#" class="btn btn-secondary"> Create Customer</a>
            <a href="#" class="btn btn-secondary">Update Customer</a>
            <a href="#" class="btn btn-danger">Delete Customer</a>
        </div>

        <br>
        <a href="adminWelcome.jsp" class="btn btn-primary">Back to Admin Home</a>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@1.16.1/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
