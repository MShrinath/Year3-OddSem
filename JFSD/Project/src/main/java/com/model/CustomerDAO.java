package com.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {
    private static Connection connection; // Database connection

    // Constructor to initialize with database connection (typically via DI)

    public CustomerDAO(Connection connection) {
        this.connection = connection;
    }

    // Method to retrieve a customer by ID
    public Customer getCustomerById(int customerId) throws SQLException {
        Customer customer = null;
        String sql = "SELECT * FROM customer WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, customerId);
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    customer = extractCustomerFromResultSet(resultSet);
                }
            }
        }
        return customer;
    }

    // Method to retrieve all customers
    public static List<Customer> getAllCustomers() throws SQLException {
        List<Customer> customers = new ArrayList<>();
        String sql = "SELECT * FROM customer";
        try (PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                Customer customer = null;
				try {
					customer = extractCustomerFromResultSet(resultSet);
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
                customers.add(customer);
            }
        }
        return customers;
    }

    // Helper method to extract Customer object from ResultSet
    private static Customer extractCustomerFromResultSet(ResultSet resultSet) throws SQLException {
        return new Customer(
                resultSet.getInt("id"),
                resultSet.getString("name"),
                resultSet.getString("mail"),
                resultSet.getString("password"),
                resultSet.getInt("age"),
                resultSet.getString("gender"),
                resultSet.getString("username"),
                resultSet.getString("phone_number")
        );
    }
}