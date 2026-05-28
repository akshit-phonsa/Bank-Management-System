package com.controller;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.sql.Date;

@WebServlet("/TransactionServlet")
public class TransactionProcessingServlet extends HttpServlet {
    
	private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";// Replace with your DB URL

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	response.setContentType("application/json");

        // Retrieve form parameters
        String transactionId = request.getParameter("transactionId");
        String customerSSN = request.getParameter("customerSSN");
        String customerName = request.getParameter("customerName");
        String accountId = request.getParameter("accountId");
        String adhaarCard = request.getParameter("adhaarCard");
        String panCard = request.getParameter("panCard");
        String address = request.getParameter("address");
        String transactionDate = request.getParameter("transactionDate");
        String contactNumber = request.getParameter("contactNumber");
        String transactionMode = request.getParameter("transactionMode");
        String transactionType = request.getParameter("transactionType");
        System.out.println(transactionType);
        String transactionAmount = request.getParameter("transactionAmount");

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            conn = DriverManager.getConnection(DB_URL);

            // Handle DEBIT or CREDIT operation
            if (transactionType.equalsIgnoreCase("Debit")) {
            	System.out.println(transactionType);
                String updateQuery = "UPDATE Customers SET account_balance = account_balance - ? WHERE ssn_id = ? AND account_balance >= ?";
                stmt = conn.prepareStatement(updateQuery);
                stmt.setDouble(1, Double.parseDouble(transactionAmount));
                stmt.setString(2, customerSSN);
                stmt.setDouble(3, Double.parseDouble(transactionAmount));

                int rowsAffected = stmt.executeUpdate();

                if (rowsAffected == 0) {
                	System.out.println("Failure");
                	response.sendRedirect("failure.html");
                    return;
                }
            } else {
                String updateQuery = "UPDATE Customers SET account_balance = account_balance + ? WHERE ssn_id = ?";
                stmt = conn.prepareStatement(updateQuery);
                stmt.setDouble(1, Double.parseDouble(transactionAmount));
                stmt.setString(2, customerSSN);

                int rowsAffected = stmt.executeUpdate();

                if (rowsAffected == 0) {
                	response.sendRedirect("failure.html");
                    return;
                }
            }

            // Insert transaction record
            String insertQuery = "INSERT INTO Transactions (customer_ssn, customer_name, account_id, adhaar_card, pan_card, address, transaction_date, contact_number, transaction_mode, transaction_type, transaction_amount) "
                               + "VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(insertQuery);
            stmt.setString(1, customerSSN);
            stmt.setString(2, customerName);
            stmt.setLong(3, Long.parseLong(accountId));
            stmt.setString(4, adhaarCard);
            stmt.setString(5, panCard);
            stmt.setString(6, address);
            stmt.setString(7, transactionDate);  
            stmt.setString(8, contactNumber);
            stmt.setString(9, transactionMode);
            stmt.setString(10, transactionType);
            stmt.setDouble(11, Double.parseDouble(transactionAmount));
            stmt.executeUpdate();

            // Redirect to success page
            response.sendRedirect("success.html");

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect("failure.html");
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}