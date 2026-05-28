package com.controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CustomerValidationServlet")
public class CustomerValidationServlet extends HttpServlet {
    private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true"; // Update your DB path

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String customerSSN = request.getParameter("customerSSN");
        String dob = request.getParameter("dob");

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            // Validate the user credentials
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            conn = DriverManager.getConnection(DB_URL);

            String validateQuery = "SELECT * FROM Customers WHERE ssn_id = ? AND dob = ?";
            stmt = conn.prepareStatement(validateQuery);
            stmt.setString(1, customerSSN);
            stmt.setDate(2, Date.valueOf(dob));
            rs = stmt.executeQuery();

            if (rs.next()) {
                // If valid, fetch transactions
                String transactionsQuery = "SELECT * FROM Transactions WHERE customer_ssn = ?";
                stmt = conn.prepareStatement(transactionsQuery);
                stmt.setString(1, customerSSN);
                rs = stmt.executeQuery();

                request.setAttribute("transactions", rs);
                request.getRequestDispatcher("showCustomers.jsp").forward(request, response);
            } else {
                // Invalid credentials
                request.setAttribute("error", "Invalid SSN or DOB. Please try again.");
                request.getRequestDispatcher("showCustomers.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("showCustomers.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (stmt != null) stmt.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
}
