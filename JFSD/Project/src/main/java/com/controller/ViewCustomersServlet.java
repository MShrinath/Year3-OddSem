package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.model.Customer;

@WebServlet("/ViewCustomersServlet")
public class ViewCustomersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<html><head><title>All Customers</title></head><body>");

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to the database
            String url = "jdbc:mysql://localhost:3306/ep-project";
            String username = "root";
            String password = "2200032487";
            conn = DriverManager.getConnection(url, username, password);

            // SQL query to fetch all customers
            String sql = "SELECT id, name, mail, age, gender, username, phone_number FROM customer";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            // Collecting customer data into a list
            List<Customer> customers = new ArrayList<>();
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String mail = rs.getString("mail");
                int age = rs.getInt("age");
                String gender = rs.getString("gender");
                String username1 = rs.getString("username");
                String phoneNumber = rs.getString("phone_number");

                Customer customer = new Customer(id, name, mail, phoneNumber, age, gender, username1, phoneNumber);
                customers.add(customer);
            }

            // Set customers attribute in request
            request.setAttribute("customers", customers);
            request.getRequestDispatcher("viewUsers.jsp").forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            out.println("Exception occurred: " + e.getMessage());
        } finally {
            // Close all database resources
            try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (stmt != null) stmt.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }

        out.println("</body></html>");
    }
}
