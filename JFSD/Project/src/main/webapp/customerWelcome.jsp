<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome Customer</title>
    <style>
        /* Global Styles */
        body {
            font-family: Arial, sans-serif;
            background-color: #000; /* Black background */
            color: #fff; /* White text color */
            margin: 0;
            padding: 0;
        }
        .navbar {
            background-color: #111; /* Darker black for the navbar */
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
            background-color: #444; /* Darker gray on hover */
            color: white;
        }
        .navbar-right {
            float: right;
        }
        .container {
            text-align: center;
            padding: 50px;
        }
        h1 {
            color: #fff; /* White color for heading */
            font-size: 36px; /* Increase the font size of the heading */
        }
        .link-button {
            display: inline-block;
            margin: 20px;
            padding: 20px;
            background-color: #4CAF50; /* Green background */
            color: white;
            text-decoration: none;
            font-size: 20px;
            border-radius: 10px;
            transition: background-color 0.3s, transform 0.3s;
        }
        .link-button:hover {
            background-color: #45a049; /* Darker green background on hover */
            transform: scale(1.05);
        }
        .place {
            background-color: #333; /* Dark gray background for place cards */
            border: 1px solid #555; /* Slightly lighter gray border */
            margin: 20px;
            padding: 20px;
            width: calc(30% - 40px); /* Adjust width for 3 items in a row */
            box-sizing: border-box;
            text-align: center;
            display: inline-block;
            vertical-align: top;
            text-decoration: none;
            color: #fff; /* White text color */
            border-radius: 10px;
            transition: background-color 0.3s;
        }
        .place img {
            width: 100%;
            height: auto;
            border-bottom: 1px solid #555; /* Match the border color */
            margin-bottom: 10px;
            border-radius: 10px 10px 0 0;
        }
        .place h2, .place p {
            color: #fff; /* White color for headings and paragraphs in place cards */
        }
        .place:hover {
            background-color: #444; /* Darker gray on hover */
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <a href="#" class="active">Home</a>
        <a href="CustomerProfileServlet">Profile</a> <!-- Link to fetch profile -->
        <a href="UpdateProfile.jsp">Update Profile</a> <!-- Link to update profile -->
        <div class="navbar-right">
            <a href="#">Welcome <%= session.getAttribute("username") %></a>
            <a href="CustomerLogoutServlet">Logout</a>
        </div>
    </div>

    <!-- Content -->
    <div class="container">
        <h1>Places to Visit In India</h1>
        <p>Welcome, <%= session.getAttribute("username") %></p>

        <div class="place">
            <a href="placesInDelhi.jsp">
                <img src="images/new delhi.jpg" alt="New Delhi">
                <h2>New Delhi</h2>
                <p>Explore the vibrant capital of India.</p>
            </a>
        </div>
        <div class="place">
            <a href="placesInTamilnadu.jsp">
                <img src="images/tamilnadu.jpg" alt="Tamil Nadu">
                <h2>Tamil Nadu</h2>
                <p>Discover the rich heritage and culture of Tamil Nadu.</p>
            </a>
        </div>
        <div class="place">
            <a href="placesInHyderabad.jsp">
                <img src="images/hyderabad.jpg" alt="Hyderabad">
                <h2>Hyderabad</h2>
                <p>Visit the historical and modern marvels of Hyderabad.</p>
            </a>
        </div>
    </div>
</body>
</html>
