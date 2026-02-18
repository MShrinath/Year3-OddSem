package com.controller;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/CustomerLoginServlet")
public class CustomerLoginServlet extends HttpServlet 
{

    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
    	 String username = request.getParameter("username");
         String password = request.getParameter("password");
         
    
         String jdbcUrl = "jdbc:mysql://localhost:3306/EP-Project";
         String dbUser = "root";
         String dbPassword = "2200032487";
         
         Connection conn = null;
         PreparedStatement stmt = null;
         ResultSet rs = null;
         
         try 
         {
             Class.forName("com.mysql.cj.jdbc.Driver");  
             conn = DriverManager.getConnection(jdbcUrl, dbUser, dbPassword);
             String sql = "SELECT * FROM customer WHERE username=? AND password=?";
             stmt = conn.prepareStatement(sql);
             stmt.setString(1, username);
             stmt.setString(2, password);
             rs = stmt.executeQuery();
             
             if (rs.next()) 
             {
                
                 HttpSession session = request.getSession();
                 session.setAttribute("username", username); 
                 response.sendRedirect("customerWelcome.jsp");
             } 
             else 
             {
                 response.sendRedirect("customerlogin.jsp"); 
             }
             
         } 
         catch (ClassNotFoundException | SQLException ex) 
         {
             ex.printStackTrace();
             response.sendRedirect("customerlogin.jsp"); 
         } 
         finally 
         {
             try 
             {
                 if (rs != null) rs.close();
                 if (stmt != null) stmt.close();
                 if (conn != null) conn.close();
             } 
             catch (SQLException ex) 
             {
                 ex.printStackTrace();
             }
         }
    }
}
