<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Management System - Home</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }

        .navbar {
            background-color: #007bff;
        }

        .navbar-brand {
            color: white;
            font-weight: bold;
        }

        .navbar-brand:hover {
            color: #cce5ff;
        }

        .banner {
            background: linear-gradient(to right, #007bff, #0056b3);
            color: white;
            padding: 60px 20px;
            text-align: center;
        }

        .banner h1 {
            font-size: 3rem;
            margin-bottom: 15px;
        }

        .banner p {
            font-size: 1.2rem;
        }

        .card-section {
            margin: 40px 0;
        }

        .card {
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            border: none;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card img {
            max-height: 150px;
            object-fit: cover;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
        }

        .footer {
            background-color: #007bff;
            color: white;
            padding: 10px;
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
<% 
 HttpSession session1 = request.getSession(false);
if(session1 == null || session1.getAttribute("managerId") == null){
	response.sendRedirect("welcome.html");
}
%>
<!-- Navbar -->
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="hom2.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home2.jsp">Home</a>
        <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button>
        </div>
        
    </div>
</nav>

<!-- Banner -->
<div class="banner">
    <h1>Welcome to Bank Management System</h1>
    <p>Your one-stop solution for managing banking operations efficiently</p>
</div>

<!-- Card Section -->
<div class="container card-section mx-auto">
    <h2 class="text-center mb-4">Explore Features</h2>
    <div class="row g-4">
        <!-- Customer Management Card -->
        <div class="col-md-4">
            <div class="card">
                <img src="media/images1.jfif" class="card-img-top" alt="Customer Management">
                <div class="card-body text-center">
                    <h5 class="card-title">Customer Management</h5>
                    <p class="card-text">Easily manage customer details and profiles.</p>
                    <a href="customer_management.jsp" class="btn btn-primary">Go to Customer Management</a>
                </div>
            </div>
        </div>

		<div class="col-md-4">
            <div class="card">
                <img src="media/images1.jfif" class="card-img-top" alt="Employee Registration">
                <div class="card-body text-center">
                    <h5 class="card-title">Employee Registration</h5>
                    <p class="card-text">Easily manage employee details and profiles.</p>
                    <a href="register.html" class="btn btn-primary">Go to Employee Management</a>
                </div>
            </div>
        </div>
        <!-- Loan Management Card -->
        <div class="col-md-4">
            <div class="card">
                <img src="media/images2.png" class="card-img-top" alt="Loan Management">
                <div class="card-body text-center">
                    <h5 class="card-title">Loan Management</h5>
                    <p class="card-text">Initiate, update, and cancel customer loans seamlessly.</p>
                    <a href="loan_management.jsp" class="btn btn-primary">Go to Loan Management</a>
                </div>
            </div>
        </div>

        <!-- Transaction Processing Card -->
        <div class="col-md-4">
            <div class="card">
                <img src="media/images3.jpg" class="card-img-top" alt="Transaction Processing">
                <div class="card-body text-center">
                    <h5 class="card-title">Transaction Processing</h5>
                    <p class="card-text">Record and manage customer transactions securely.</p>
                    <a href="fetchCustomer.jsp" class="btn btn-primary">Go to Transaction Processing</a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<div class="footer">
    <p>&copy; 2024 Bank Management System. All rights reserved.</p>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>