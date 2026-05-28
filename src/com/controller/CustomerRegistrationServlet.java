package com.controller;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/registerCustomer")
public class CustomerRegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Database connection details

    private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        String ssnId = request.getParameter("ssnId");
        String name = request.getParameter("name");
        String accountNumber = request.getParameter("accountNumber");
        String ifscCode = request.getParameter("ifscCode");
        String accountBalance = request.getParameter("accountBalance");
        String aadhaarNumber = request.getParameter("aadhaarNumber");
        String panCard = request.getParameter("panCard");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String maritalStatus = request.getParameter("maritalStatus");
        String email = request.getParameter("email");
        String contactNumber = request.getParameter("contactNumber");
        String address = request.getParameter("address");

        try {
            
        	 Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
             Connection connection = DriverManager.getConnection(DB_URL);

            
            String query = "INSERT INTO Customers (ssn_id, name, account_number, ifsc_code, account_balance, "
                    + "aadhaar_number, pan_card, dob, gender, marital_status, email, contact_number, address) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement preparedStatement = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
            preparedStatement.setLong(1, Long.parseLong(ssnId));
            preparedStatement.setString(2, name);
            preparedStatement.setString(3, accountNumber);
            preparedStatement.setString(4, ifscCode);
            preparedStatement.setBigDecimal(5, new java.math.BigDecimal(accountBalance));
            preparedStatement.setString(6, aadhaarNumber);
            preparedStatement.setString(7, panCard);
            preparedStatement.setDate(8, Date.valueOf(dob));
            preparedStatement.setString(9, gender);
            preparedStatement.setString(10, maritalStatus);
            preparedStatement.setString(11, email);
            preparedStatement.setString(12, contactNumber);
            preparedStatement.setString(13, address);

            int rowsInserted = preparedStatement.executeUpdate();

            if (rowsInserted > 0) {
                ResultSet generatedKeys = preparedStatement.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int customerId = generatedKeys.getInt(1);

                    
                    out.print("{\"success\": true, \"customerId\": \"" + customerId + "\", \"name\": \"" + name
                            + "\", \"email\": \"" + email + "\"}");
                }
            } else {
                out.print("{\"success\": false, \"message\": \"Customer registration failed.\"}");
            }

            preparedStatement.close();
            connection.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"success\": false, \"message\": \"Customer already exists\"}");
        }
    }
}