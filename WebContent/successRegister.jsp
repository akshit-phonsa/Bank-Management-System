<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Success</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="card">
            <div class="card-header bg-success text-white">
                <h2>Customer Registration Successful</h2>
            </div>
            <div class="card-body">
                <p><strong>SSN ID:</strong> <%= request.getAttribute("ssn_id") %></p>
                <p><strong>Account Number:</strong> <%= request.getAttribute("account_number") %></p>
                <p><strong>Name:</strong> <%= request.getAttribute("name") %></p>
                <p><strong>Email:</strong> <%= request.getAttribute("email") %></p>
                <a href="home.jsp" class="btn btn-primary">Go to Home</a>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>