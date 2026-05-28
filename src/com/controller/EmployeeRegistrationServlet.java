package com.controller;


import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
//
//@WebServlet("/registerEmployee")
//public class EmployeeRegistrationServlet extends HttpServlet {
//    private static final long serialVersionUID = 1L;
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
//            throws ServletException, IOException {
//        response.setContentType("application/json");
//        PrintWriter out = response.getWriter();
//
//        String firstName = request.getParameter("firstName");
//        String lastName = request.getParameter("lastName");
//        String email = request.getParameter("email");
//        String password = request.getParameter("password");
//        String contactNumber = request.getParameter("contactNumber");
//        String address = request.getParameter("address");
//
//        // Validate input
//        if (firstName == null || firstName.isEmpty() || 
//            lastName == null || lastName.isEmpty() || 
//            email == null || email.isEmpty() || 
//            password == null || password.isEmpty() || 
//            contactNumber == null || contactNumber.isEmpty()) {
//            out.write("{\"status\":\"error\", \"message\":\"All fields are required.\"}");
//            return;
//        }
//
//        Connection conn = null;
//        PreparedStatement ps = null;
//
//        try {
//            // Database connection
//            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
//            conn = DriverManager.getConnection("jdbc:derby:D:\\Users\\2733044\\MyDB;create=true");
//
//            // Insert data into database
//            String sql = "INSERT INTO employees (first_name, last_name, email, password, contact_number, address) VALUES (?, ?, ?, ?, ?, ?)";
//            ps = conn.prepareStatement(sql);
//            ps.setString(1, firstName);
//            ps.setString(2, lastName);
//            ps.setString(3, email);
//            ps.setString(4, password);
//            ps.setString(5, contactNumber);
//            ps.setString(6, address);
//
//            int result = ps.executeUpdate();
//            if (result > 0) {
//                out.write("{\"status\":\"success\", \"message\":\"Employee registered successfully.\"}");
//            } else {
//                out.write("{\"status\":\"error\", \"message\":\"Registration failed. Please try again.\"}");
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//            out.write("{\"status\":\"error\", \"message\":\"An error occurred.\"}");
//        } finally {
//            try {
//                if (ps != null) ps.close();
//                if (conn != null) conn.close();
//            } catch (Exception e) {
//                e.printStackTrace();
//            }
//        }
//    }
//}
import java.sql.ResultSet;
import java.sql.Statement;

@WebServlet("/registerEmployee")
public class EmployeeRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";
  

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();
        HttpSession session = request.getSession();

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String contactNumber = request.getParameter("contactNumber");
        String address = request.getParameter("address");

        try {
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            Connection connection = DriverManager.getConnection(DB_URL);

            String query = "INSERT INTO employees (first_name, last_name, email, password, contact_number, address) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement preparedStatement = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
            preparedStatement.setString(1, firstName);
            preparedStatement.setString(2, lastName);
            preparedStatement.setString(3, email);
            preparedStatement.setString(4, password);
            preparedStatement.setString(5, contactNumber);
            preparedStatement.setString(6, address);
            
            session.setAttribute("employee_fname", firstName);
            session.setAttribute("employee_lname", lastName);
            session.setAttribute("employee_email", email);
            session.setAttribute("employee_contact", contactNumber);
            session.setAttribute("employee_address", address);

            int rowsInserted = preparedStatement.executeUpdate();
            if (rowsInserted > 0) {
                ResultSet generatedKeys = preparedStatement.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int employeeId = generatedKeys.getInt(1);
                    out.print("{\"success\": true, \"employeeId\": \"" + employeeId + "\"}");
                }
            } else {
                out.print("{\"success\": false, \"message\": \"Failed to register employee.\"}");
            }

            preparedStatement.close();
            connection.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\": false, \"message\": \"Employee already exits\"}");
        }
    }
}
