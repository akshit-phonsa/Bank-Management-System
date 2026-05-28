<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Management</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
           background: url('media/transactionManager.jpg') no-repeat center center fixed;
            background-size: cover;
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

      
  
		.card-custom {
		    margin-bottom: 30px;
		    border-radius: 12px;
		    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
		    padding: 30px;
		    background-color: #ffffffd1;
		}

        .card-custom .card-title {
            font-size: 1.6rem;
            font-weight: bold;
            color: #343a40;
        }

        .card-custom .btn-custom {
            background-color: #007bff;
            color: white;
            font-size: 1.1rem;
            padding: 10px;
            border-radius: 8px;
        }

        .card-custom .btn-custom:hover {
            background-color: #0056b3;
        }

        .text-center {
            margin-top: 20px;
        }

        @media (max-width: 768px) {
            .card-custom {
                padding: 20px;
            }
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
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg mb-5">
    <div class="container">
        <a class="navbar-brand" href="home.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home.jsp">Home</a>
<!--         <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button>
 -->        </div>
        
    </div>
</nav>

    <div class="container">
        <div class="row justify-content-center">
            <!-- Card for Create Loan Request -->
            <div class="col-md-4">
                <div class="card-custom">
                    <h5 class="card-title text-center">Create Loan Request</h5>
                    <p class="text-center">Make a new loan request for a customer.</p>
                    <div class="text-center">
                        <button class="btn btn-custom" onclick="window.location.href='loan_request.html'">Create Loan</button>
                    </div>
                </div>
            </div>

            <!-- Card for Edit & Delete Loan Request -->
            <div class="col-md-4">
                <div class="card-custom">
                    <h5 class="card-title text-center">Edit Loan Request</h5>
                    <p class="text-center">Update an existing loan request.</p>
                    <div class="text-center">
                        <button class="btn btn-custom" onclick="window.location.href='searchLoanUpdate.html'">Edit Loan</button>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card-custom">
                    <h5 class="card-title text-center">Delete Loan Request</h5>
                    <p class="text-center">Cancel an existing loan request.</p>
                    <div class="text-center">
                        <button class="btn btn-custom" onclick="window.location.href='searchLoanDelete.html'">Delete Loan</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>