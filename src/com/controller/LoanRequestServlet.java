package com.controller;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/LoanRequestServlet")
public class LoanRequestServlet extends HttpServlet {

	private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Set response content type
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        // Fetch form data
        String customerSSN = request.getParameter("customerSSN");
        String customerName = request.getParameter("customerName");
        String employerName = request.getParameter("employerName");
        String employerAddress = request.getParameter("employerAddress");
        String email = request.getParameter("email");
        String contactNumber = request.getParameter("contactNumber");
        String address = request.getParameter("address");
        String maritalStatus = request.getParameter("maritalStatus");
        String occupation = request.getParameter("occupation");
        String loanAmount = request.getParameter("loanAmount");
        String loanDuration = request.getParameter("loanDuration");

        // Database connection
        try {
        	 try {
				Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
        	Connection conn = DriverManager.getConnection(DB_URL);
            String sql = "INSERT INTO LoanRequests (customerSSN, customerName, employerName, employerAddress, email, " +
                         "contactNumber, address, maritalStatus, occupation, loanAmount, loanDuration) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, customerSSN);
            pstmt.setString(2, customerName);
            pstmt.setString(3, employerName);
            pstmt.setString(4, employerAddress);
            pstmt.setString(5, email);
            pstmt.setString(6, contactNumber);
            pstmt.setString(7, address);
            pstmt.setString(8, maritalStatus);
            pstmt.setString(9, occupation);
            pstmt.setString(10, loanAmount);
            pstmt.setString(11, loanDuration);

            int rows = pstmt.executeUpdate();

            // Show success message
            if (rows > 0) {
                /*out.println("<html><body>");
                out.println("<h3>Loan Request Submitted Successfully!</h3>");
                out.println("<p><strong>Customer Name:</strong> " + customerName + "</p>");
                out.println("<p><strong>Loan Amount:</strong> " + loanAmount + "</p>");
                out.println("<a href='home.jsp'>Go back to Home</a>");
                out.println("</body></html>");*/
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Loan Request Created Successfully!');"+
                		"window.location='home.jsp';"+
                "</script>");
            } else {
                /*out.println("<html><body><h3>Failed to submit loan request.</h3></body></html>");*/
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Try Again');"+
                		"window.location='home.jsp';"+
                "</script>");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            /*out.println("<html><body><h3>Error: " + e.getMessage() + "</h3></body></html>");*/
            response.setContentType("text/html");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("<script type='text/javascript'>"+
            "alert('Try Again');"+
            		"window.location='home.jsp';"+
            "</script>");
        }
    }
}