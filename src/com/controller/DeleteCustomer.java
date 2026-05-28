package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class DeleteCustomer
 */
@WebServlet("/DeleteCustomer")
public class DeleteCustomer extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteCustomer() {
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
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String contact = request.getParameter("contact");
        String address = request.getParameter("address");

        try{
        	Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
        	Connection conn = DriverManager.getConnection(DB_URL);
            response.setContentType("text/html");
        	String query = "DELETE FROM customers WHERE ssn_id = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, ssnId);

            int rowsUpdated = stmt.executeUpdate();
            if (rowsUpdated > 0) {
                /*response.getWriter().print("<h3>Customer Deleted successfully!</h3>");*/
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Customer details deleted successfully');"+
                		"window.location='home.jsp';"+
                "</script>");
            } else {
                /*response.getWriter().print("<h3>Deletion failed!</h3>");*/
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Try again');"+
                		"window.location='home.jsp';"+
                "</script>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("<h3>Error Deleting customer details.</h3>");
        }
	}

}
