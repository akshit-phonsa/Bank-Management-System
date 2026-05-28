<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Management</title>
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
        .header-banner {
            background: linear-gradient(to right, #007FFF, #004080);
            color: white;
            text-align: center;
            padding: 20px 0;
            margin-bottom: 30px;
            border-radius: 0 0 15px 15px;
        }
        .card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        }
        .btn-custom {
            background-color: #007FFF;
            color: white;
        }
        .btn-custom:hover {
            background-color: #004080;
            color: white;
        }
        .icon-placeholder {
            width: 60px;
            height: 60px;
            margin-bottom: 15px;
            background-color: #d9e6f2;
            border-radius: 50%;
        }
        .icon{
            width: 60px;
            height: 60px;
        }
    </style>
</head>
<body>
<% 
 HttpSession session1 = request.getSession(false);
if(session1 == null || session1.getAttribute("employeeId") == null){
	response.sendRedirect("welcome.html");
}
%>
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="home.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home.jsp">Home</a>
        <!-- <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button> -->
        </div>
        
    </div>
</nav>
<div class="container">
    <div class="header-banner">
        <h1>Customer Management</h1>
        <p>Efficiently manage all customer-related activities</p>
    </div>

    <div class="row justify-content-center">
        <!-- Register New Customer -->
        <div class="col-md-4">
            <div class="card text-center p-3">
                <div class="icon-placeholder mx-auto"> <img class="icon" src="media/images4.jpg" alt=""></div>
                <h5 class="card-title">Register New Customer</h5>
                <p class="card-text">Add a new customer to the system with all required details.</p>
                <a href="register_customer.html" class="btn btn-custom">Register Now</a>
            </div>
        </div>

        
        <div class="col-md-4">
            <div class="card text-center p-3">
                <div class="icon-placeholder mx-auto"><img class="icon" src="media/images5.png" alt=""></div>
                <h5 class="card-title">Update Customer</h5>
                <p class="card-text">Update details of existing customers with accuracy.</p>
                <a href="searchUpdate.html" class="btn btn-custom">Update Details</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card text-center p-3">
                <div class="icon-placeholder mx-auto"><img class="icon" src="media/images6.jpg"alt=""></div>
                <h5 class="card-title">Delete Customer</h5>
                <p class="card-text">Remove customer records from the system securely.</p>
                <a href="searchDelete.html" class="btn btn-custom">Delete Customer</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>