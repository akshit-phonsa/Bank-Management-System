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

/**
 * Servlet implementation class SearchCustomerServlet
 */
@WebServlet("/SearchCustomerServlet")
public class SearchCustomerServlet extends HttpServlet {
	private static final String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true";
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SearchCustomerServlet() {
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
		String ssnId = request.getParameter("ssnId");
        try  {
        	 Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
        	Connection conn = DriverManager.getConnection(DB_URL);
            String query = "SELECT * FROM Customers WHERE ssn_id = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, ssnId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                request.setAttribute("ssnId", ssnId);
                request.setAttribute("accountNumber", rs.getString("account_number"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("contact", rs.getString("contact_number"));
                request.setAttribute("address", rs.getString("address"));
                stmt.close();
                rs.close();
                request.getRequestDispatcher("edit_customer.jsp").forward(request, response);
            } else {
            	response.setContentType("text/html");
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write("<script type='text/javascript'>"+
                "alert('Customer Not Found');"+
                		"window.location='home.jsp';"+
                "</script>");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write("<script type='text/javascript'>"+
            "alert('Customer Not Found');"+
            		"window.location='home.jsp';"+
            "</script>");
        }
	}

}
