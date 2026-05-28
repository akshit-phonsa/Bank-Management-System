package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SearchLoanDelete
 */
@WebServlet("/SearchLoanDelete")
public class SearchLoanDelete extends HttpServlet {
	private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SearchLoanDelete() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 String ssnId = request.getParameter("ssnId");
	        Connection conn = null;
	        PreparedStatement stmt = null;
	        ResultSet rs = null;

	        try {
	            // Connect to the database
	        	Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
	        	conn = DriverManager.getConnection(DB_URL);

	            // Query to check if SSN exists
	            String query = "SELECT * FROM LoanRequests WHERE customerSSN = ?";
	            stmt = conn.prepareStatement(query);
	            stmt.setString(1, ssnId);
	            rs = stmt.executeQuery();

	            if (rs.next()) {
	                // If SSN exists, redirect to the update page with pre-filled data
	            	request.setAttribute("ssnId", ssnId);
	                request.setAttribute("customerName", rs.getString("customerName"));
	                request.setAttribute("occupation", rs.getString("occupation"));
	                request.setAttribute("employerName", rs.getString("employerName"));
	                request.setAttribute("loanAmount", rs.getString("loanAmount"));
	                RequestDispatcher dispatcher = request.getRequestDispatcher("deleteLoan.jsp");
	                dispatcher.forward(request, response);
	            } else {
	                // If SSN does not exist, show an error
	                /*response.getWriter().println("<h3>Customer with SSN ID " + ssnId + " not found.</h3>");
	                response.getWriter().println("<a href='search.html'>Go Back</a>");*/
	            	response.setContentType("text/html");
	                response.setCharacterEncoding("UTF-8");
	                response.getWriter().write("<script type='text/javascript'>"+
	                "alert('Wrong SSN ID. Try Again!');"+
	                		"window.location='home.jsp';"+
	                "</script>");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	            response.getWriter().println("An error occurred while searching for the customer.");
	        } finally {
	            try {
	                if (rs != null) rs.close();
	                if (stmt != null) stmt.close();
	                if (conn != null) conn.close();
	            } catch (SQLException e) {
	                e.printStackTrace();
	            }
	        }
	    }
	}

