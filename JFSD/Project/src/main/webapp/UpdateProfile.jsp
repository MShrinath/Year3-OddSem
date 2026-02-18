<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Profile</title>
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
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: inline-block;
            width: 120px;
            font-weight: bold;
        }
        .form-group input {
            width: calc(100% - 120px);
            padding: 5px;
            margin-left: 10px;
        }
        .form-group select {
            width: calc(100% - 120px);
            padding: 5px;
            margin-left: 10px;
        }
        .form-group button {
            padding: 8px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 3px;
        }
        .form-group button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Update Profile</h1>
        
        <form action="UpdateProfileServlet" method="POST">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<%= request.getAttribute("name") %>" required>
            </div>
            <div class="form-group">
                <label for="mail">Mail:</label>
                <input type="email" id="email" name="mail" value="<%= request.getAttribute("mail") %>" required>
            </div>
            <div class="form-group">
                <label for="age">Age:</label>
                <input type="number" id="age" name="age" value="<%= request.getAttribute("age") %>" required>
            </div>
            <div class="form-group">
                <label for="gender">Gender:</label>
                <select id="gender" name="gender" required>
                    <option value="Male" <% if ("Male".equals(request.getAttribute("gender"))) { %>selected<% } %>>Male</option>
                    <option value="Female" <% if ("Female".equals(request.getAttribute("gender"))) { %>selected<% } %>>Female</option>
                </select>
            </div>
            <div class="form-group">
                <label for="phoneNumber">Phone Number:</label>
                <input type="text" id="phoneNumber" name="phoneNumber" value="<%= request.getAttribute("phoneNumber") %>" required>
            </div>
            <div class="form-group">
                <button type="submit">Update</button>
            </div>
        </form>
        
        <a href="customerWelcome.jsp">Back to Home</a>
    </div>
</body>
</html>
