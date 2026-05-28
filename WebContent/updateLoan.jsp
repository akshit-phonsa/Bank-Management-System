<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Loan Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
           background: url('media/transactionManager.jpg') no-repeat center center fixed;
            background-size: cover;
        }
        .navbar {
        font-weight: bold;
            background-color: #007bff;
        }
        /* .container{
        color:white;
        } */
        .form-container {
            margin-top: 50px;
            background: #ffffffb3;
            border-radius: 8px;
            padding: 20px;
            color: black;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>
<body>
 <nav class="navbar navbar-expand-lg mb-5 ">
    <div class="container">
        <a class="navbar-brand text-white" href="home.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home.jsp">Home</a>
<!--         <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button>
 -->        </div>
        
    </div>
</nav>
    <div class="container">
        <h2 class="text-center mb-4 text-white">Update Loan Details</h2>
        <div class="row justify-content-center">
            <div class="col-md-6 form-container">
                <form action="updateLoanServlet" method="post">
                    <div class="mb-3">
                        <label for="ssnId" class="form-label">Customer SSN ID</label>
                        <input type="text" class="form-control" id="ssnId" name="ssnId" readonly value="${ssnId}">
                    </div>
                    <div class="mb-3">
                        <label for="customerName" class="form-label">Customer Name</label>
                        <input type="text" class="form-control" id="customerName" name="customerName" value="${customerName}" required>
                    </div>
                    <div class="mb-3">
                        <label for="occupation" class="form-label">Occupation</label>
                        <input type="text" class="form-control" id="occupation" name="occupation" value="${occupation}" required>
                    </div>
                    <div class="mb-3">
                        <label for="employerName" class="form-label">Employer Name</label>
                        <input type="text" class="form-control" id="employerName" name="employerName" value="${employerName}" required>
                    </div>
                    <div class="mb-3">
                        <label for="loanAmount" class="form-label">Loan Amount</label>
                        <input type="number" class="form-control" min="1" id="loanAmount" name="loanAmount" value="${loanAmount}" required>
                    </div>
                    <div class="text-center">
                        <button type="submit" class="btn btn-primary w-100">Update</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>