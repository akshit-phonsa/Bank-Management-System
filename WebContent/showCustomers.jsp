<%@ page import="java.sql.ResultSet" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Transactions</title>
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
       
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg mb-3">
    <div class="container">
        <a class="navbar-brand" href="welcome.html">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="welcome.html">Home</a>
<!--         <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button>
 -->        </div>
        
    </div>
</nav>
    <div class="container">
        <h2 class="text-center">Customer Transactions</h2>

        <!-- Error Message -->
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
        <div class="alert alert-danger text-center" role="alert">
            <%= error %>
        </div>
        <%
            }
        %>

        <!-- Form -->
        <form method="post" action="CustomerValidationServlet">
            <div class="mb-3">
                <label for="customerSSN" class="form-label">Customer SSN</label>
                <input type="text" name="customerSSN" id="customerSSN" class="form-control" required>
            </div>
            <div class="mb-3">
                <label for="dob" class="form-label">Date of Birth</label>
                <input type="date" name="dob" id="dob" class="form-control" required>
            </div>
            <button type="submit" class="btn btn-primary w-100">Check Transactions</button>
        </form>

        <!-- Transactions Table -->
        <%
            ResultSet transactions = (ResultSet) request.getAttribute("transactions");
            if (transactions != null) {
        %>
        <div class="mt-4">
            <h4 class="text-center">Transaction Details</h4>
            <table class="table table-bordered">
                <thead class="table-dark">
                    <tr>
                        <th>Transaction ID</th>
                        <th>Date</th>
                        <th>Mode</th>
                        <th>Type</th>
                        <th>Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        while (transactions.next()) {
                    %>
                    <tr>
                        <td><%= transactions.getLong("transaction_id") %></td>
                        <td><%= transactions.getDate("transaction_date") %></td>
                        <td><%= transactions.getString("transaction_mode") %></td>
                        <td><%= transactions.getString("transaction_type") %></td>
                        <td><%= transactions.getDouble("transaction_amount") %></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
        <%
            }
        %>
    </div>
</body>
</html>