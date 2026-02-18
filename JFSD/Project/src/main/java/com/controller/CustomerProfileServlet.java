package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/CustomerProfileServlet")
public class CustomerProfileServlet extends HttpServlet 
{
    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/EP-Project";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASSWORD = "2200032487";

    private static final String SQL_SELECT_PROFILE = "SELECT name, mail, age, gender, username, phone_number FROM customer WHERE username=?";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");

        if (username != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD)) {
                    try (PreparedStatement preparedStatement = connection.prepareStatement(SQL_SELECT_PROFILE)) {
                        preparedStatement.setString(1, username);

                        try (ResultSet resultSet = preparedStatement.executeQuery()) {
                            if (resultSet.next()) {
                                String name = resultSet.getString("name");
                                String mail = resultSet.getString("mail");
                                int age = resultSet.getInt("age");
                                String gender = resultSet.getString("gender");
                                String phoneNumber = resultSet.getString("phone_number");

                                // Set attributes in request scope to pass to JSP
                                request.setAttribute("name", name);
                                request.setAttribute("mail", mail);
                                request.setAttribute("age", age);
                                request.setAttribute("gender", gender);
                                request.setAttribute("phoneNumber", phoneNumber);

                                // Forward to customerProfile.jsp
                                request.getRequestDispatcher("customerProfile.jsp").forward(request, response);
                            } else {
                                // Customer profile not found, handle appropriately
                                response.getWriter().println("Customer profile not found.");
                            }
                        }
                    }
                }
            } catch (ClassNotFoundException | SQLException ex) {
                ex.printStackTrace();
                throw new ServletException(ex);
            }
        } else {
            // Redirect to login page or handle session timeout
            response.sendRedirect("login.jsp");
        }
    }
}
