package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class EmployeeLogin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database credentials
    private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";
   

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String employeeId = request.getParameter("employeeId");
        String password = request.getParameter("password");

        try {
        	response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
        	response.setHeader("Pragma", "no-cache");
        	response.setDateHeader("Expires", 0);
            // Load the database driver
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");

            // Connect to the database
            Connection connection = DriverManager.getConnection(DB_URL);

            // Prepare SQL query
            String query = "SELECT * FROM employees WHERE id = ? AND password = ?";
            PreparedStatement preparedStatement = connection.prepareStatement(query);
            preparedStatement.setString(1, employeeId);
            preparedStatement.setString(2, password);

            // Execute the query
            ResultSet resultSet = preparedStatement.executeQuery();

            if (resultSet.next()) {
                // Valid credentials
                HttpSession session = request.getSession();
                session.setAttribute("employeeId", employeeId);
                session.setAttribute("role", "employee");
                response.setContentType("text/html");
                response.getWriter().println("<div style='text-align:center; color:green;'>Login Successful!</div>");
                response.sendRedirect("home.jsp");
            } else {
                // Invalid credentials
                response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Invalid credentials');"+
                		"window.location='login.jsp';"+
                "</script>");
            }

            // Close resources
            resultSet.close();
            preparedStatement.close();
            connection.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("<script type='text/javascript'>"+
            "alert('Invalid credentials');"+
            		"window.location='login.jsp';"+
            "</script>");
        }
    }
}