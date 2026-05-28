package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class updateLoanServlet
 */
@WebServlet("/updateLoanServlet")
public class updateLoanServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String ssnId = request.getParameter("ssnId");
        String customerName = request.getParameter("customerName");
        String occupation = request.getParameter("occupation");
        String employerName = request.getParameter("employerName");
        String loanAmount = request.getParameter("loanAmount");

        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            // Connect to the database
        	Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
        	 conn = DriverManager.getConnection(DB_URL);

            // Update query
            String updateQuery = "UPDATE LoanRequests SET customerName = ?, occupation = ?, employerName = ?, loanAmount = ? WHERE customerSSN = ?";
            stmt = conn.prepareStatement(updateQuery);
            stmt.setString(1, customerName);
            stmt.setString(2, occupation);
            stmt.setString(3, employerName);
            stmt.setString(4, loanAmount);
            stmt.setString(5, ssnId);

            int rowsUpdated = stmt.executeUpdate();

            if (rowsUpdated > 0) {
                // Successfully updated
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Loan details updated successfully');"+
                		"window.location='home.jsp';"+
                "</script>");
            } else {
                // No rows updated (SSN ID might not exist)
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Try Again');"+
                		"window.location='home.jsp';"+
                "</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("An error occurred while updating loan details.");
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
