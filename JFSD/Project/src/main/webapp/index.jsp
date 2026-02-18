<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home Stay Service</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('images/home.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 0;
            color: white; /* Set default text color to white for better contrast */
        }
        .overlay {
            background: rgba(0, 0, 0, 0.6); /* Dark semi-transparent overlay */
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1; /* Ensure it stays behind content */
        }
        .navbar {
            background-color: #333;
            overflow: hidden;
            padding: 10px 20px; /* Adjust padding to align logo properly */
            position: relative;
        }
        .navbar a {
            float: left;
            display: block;
            color: white;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
            font-size: 17px;
            transition: background-color 0.3s, color 0.3s;
        }
        .navbar a:hover {
            background-color: #ddd;
            color: black;
        }
        .navbar .logo {
            float: left;
            margin-right: 20px; /* Space between logo and navigation links */
        }
        .navbar img {
            height: 40px; /* Adjust logo height as needed */
        }
        .content {
            background-color: rgba(0, 0, 0, 0.6); /* More transparent background color */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            max-width: 400px;
            width: 90%;
            margin: 20px auto;
            color: white; /* Keep text color white for contrast */
        }
        h2 {
            color: #3498db;
            margin-bottom: 20px;
            font-size: 24px;
        }
        .button {
            display: inline-block;
            padding: 12px 24px;
            font-size: 18px;
            text-decoration: none;
            background-color: #3498db;
            color: white;
            border: none;
            cursor: pointer;
            margin: 10px;
            border-radius: 5px;
            transition: background-color 0.3s, box-shadow 0.3s;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        .button:hover {
            background-color: #2980b9;
            box-shadow: 0 6px 8px rgba(0, 0, 0, 0.15);
        }
    </style>
</head>
<body>
    <!-- Overlay -->
    <div class="overlay"></div>

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">
            <img src="images/logo.jpg" alt="Logo">
        </div>
        <a href="homepage.jsp">Home</a>
        <a href="AboutUs.jsp">About Us</a>
        <a href="ContactUs.jsp">Contact Us</a>
    </div>

    <!-- Main Content -->
    <div class="content">
        <h2>Home Stay Service</h2>
        <a href="adminlogin.jsp" class="button">Admin Login</a>
        <a href="customerlogin.jsp" class="button">Customer Login</a>
    </div>
</body>
</html>
