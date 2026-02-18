package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/EP-Project";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASSWORD = "2200032487";

    private static final String SQL_UPDATE_PROFILE = "UPDATE customer SET name=?, mail=?, age=?, gender=?, phone_number=? WHERE username=?";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");

        if (username != null) {
            String name = request.getParameter("name");
            String mail = request.getParameter("mail");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = request.getParameter("gender");
            String phoneNumber = request.getParameter("phoneNumber");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

                try (Connection connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD)) {
                    try (PreparedStatement preparedStatement = connection.prepareStatement(SQL_UPDATE_PROFILE)) {
                        preparedStatement.setString(1, name);
                        preparedStatement.setString(2, mail);
                        preparedStatement.setInt(3, age);
                        preparedStatement.setString(4, gender);
                        preparedStatement.setString(5, phoneNumber);
                        preparedStatement.setString(6, username);

                        int rowsAffected = preparedStatement.executeUpdate();

                        if (rowsAffected > 0) {
                            // Update successful, fetch updated profile details
                            request.setAttribute("name", name);
                            request.setAttribute("mail", mail);
                            request.setAttribute("age", age);
                            request.setAttribute("gender", gender);
                            request.setAttribute("phoneNumber", phoneNumber);

                            // Redirect to customerProfile.jsp to show updated profile
                            request.getRequestDispatcher("UpdateProfile.jsp").forward(request, response);
                        } else {
                            // Update failed, handle appropriately
                            response.getWriter().println("Failed to update profile.");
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
