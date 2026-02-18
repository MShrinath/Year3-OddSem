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

@WebServlet("/CustomerRegistrationServlet")
public class CustomerRegistrationServlet extends HttpServlet
{
  private static final long serialVersionUID = 1L;
   private static final String JDBC_URL = "jdbc:mysql://localhost:3306/ep-project";
      private static final String JDBC_USER = "root";
      private static final String JDBC_PASSWORD = "2200032487";

      // SQL query to insert data into customers table
      private static final String SQL_INSERT = "INSERT INTO customer (name, mail, password, age, gender, username, phone_number) VALUES (?, ?, ?, ?, ?, ?, ?)";

      protected void doPost(HttpServletRequest request, HttpServletResponse response)
              throws ServletException, IOException 
      {
          // read form fields
          String name = request.getParameter("name");
          String mail = request.getParameter("mail");
          String password = request.getParameter("password");
          int age = Integer.parseInt(request.getParameter("age"));
          String gender = request.getParameter("gender");
          String username = request.getParameter("username");
          String phone_number = request.getParameter("phone_number");

          try 
          {
              // Load the JDBC driver
              Class.forName("com.mysql.cj.jdbc.Driver");

              // Establish connection
              try (Connection connection = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD)) 
              {
                  // Create a prepared statement
                  try (PreparedStatement preparedStatement = connection.prepareStatement(SQL_INSERT)) 
                  {
                      preparedStatement.setString(1, name);
                      preparedStatement.setString(2, mail);
                      preparedStatement.setString(3, password);
                      preparedStatement.setInt(4, age);
                      preparedStatement.setString(5, gender);
                      preparedStatement.setString(6, username);
                      preparedStatement.setString(7, phone_number);

                      // Execute the query
                      int rows = preparedStatement.executeUpdate();
                      if (rows > 0) 
                      {
                          // Registration successful
                          response.sendRedirect("customerWelcome.jsp?name=" + username);
                      } 
                      else 
                      {
                          // Registration failed
                          response.sendRedirect("customerRegistration.jsp");
                      }
                  }
              }
          } 
          catch (ClassNotFoundException | SQLException ex) 
          {
              ex.printStackTrace();
              throw new ServletException(ex);
          }
      }

}