<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Customer</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
/* body {
        background: url('media/transactionManager.jpg') no-repeat center center fixed;
            background-size: cover;
        } */
        .navbar {
            background-color: #007bff;
           color: white; 
           
        }
        label{
        color: black;
        }
        
        
</style>
</head>

<body>
<nav class="navbar navbar-expand-lg bg-primary">
    <div class="container">
        <a class="navbar-brand" href="home.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home.jsp">Home</a>
        <!-- <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button> -->
        </div>
        
    </div>
</nav>
    <div class="container mt-5">
        <h2 class="text-center">Edit Customer Information</h2>
        <form action="UpdateCustomerServlet" method="post">
            <div class="mb-3">
                <label for="ssnId" class="form-label">SSN ID</label>
                <input type="text" class="form-control" id="ssnId" name="ssnId" value="${ssnId}" readonly>
            </div>
            <div class="mb-3">
                <label for="accountNumber" class="form-label">Account Number</label>
                <input type="text" class="form-control" id="accountNumber" name="accountNumber" value="${accountNumber}" readonly>
            </div>
            <div class="mb-3">
                <label for="name" class="form-label">Name</label>
                <input type="text" class="form-control" id="name" name="name" value="${name}" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" id="email" name="email" value="${email}" required>
            </div>
            <div class="mb-3">
                <label for="contact" class="form-label">Contact Number</label>
                <input type="text" class="form-control" id="contact" name="contact" value="${contact}" required>
            </div>
            <div class="mb-3">
                <label for="address" class="form-label">Address</label>
                <textarea class="form-control" id="address" name="address" required>${address}</textarea>
            </div>
            <button type="submit" class="btn btn-success">Update</button>
        </form>
        
        
    </div>
</body>
</html>