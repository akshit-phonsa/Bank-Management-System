<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fetch Customer Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: url('media/transactionManager.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #000;
        }

       /*  .navbar {
            background-color: rgba(0, 0, 0, 0.7);
        } */

        .navbar-brand {
            color: white;
            font-weight: bold;
        }

        .form-container {
            margin-top: 50px;
            /* background: rgb(255 255 255 / 51%); */
            background: #ffffffbd;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            backdrop-filter: blur(10px);
        }

        .success-popup {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            z-index: 1050;
            width: 90%;
            max-width: 400px;
            padding: 20px;
            border-radius: 10px;
            background-color: #d4edda;
            color: #155724;
            text-align: center;
            display: none;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .error-message {
            color: red;
            font-size: 0.875em;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg bg-primary">
    <div class="container">
        <a class="navbar-brand" href="home.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home.jsp">Home</a>
        <!-- <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button>
 -->        
 		</div>
        
    </div>
</nav>
    <div class="container">
        <h2 class="text-center mt-4 text-white">Fetch Customer Details</h2>
        <div class="row justify-content-center">
            <div class="col-md-6 form-container">
                <form method="post" action="fetchCustomer.jsp">
                    <div class="mb-3">
                        <label for="customerSSN" class="form-label">Enter Customer SSN ID</label>
                        <input type="text" name="customerSSN" id="customerSSN" class="form-control" placeholder="Enter Customer SSN ID" required>
                    </div>
                    <div class="text-center">
                        <button type="submit" class="btn btn-primary w-100">Fetch Details</button>
                    </div>
                </form>
            </div>
        </div>

        <%
            // Process form submission
            String customerSSN = request.getParameter("customerSSN");
            if (customerSSN != null && !customerSSN.isEmpty()) {
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try {
                    // Database connection setup
                    Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
                    String DB_URL = "jdbc:derby:D:\\Users\\2733044\\MyDB;create=true"; // Replace with your DB URL
                    conn = DriverManager.getConnection(DB_URL);

                    // Query to fetch customer details
                    String query = "SELECT name, account_number, aadhaar_number, pan_card, address, contact_number FROM Customers WHERE SSN_ID = ?";
                    stmt = conn.prepareStatement(query);
                    stmt.setString(1, customerSSN);
                    rs = stmt.executeQuery();

                    // Check if the customer exists
                    if (rs.next()) {
        %>
            <!-- Display fetched customer details in a form -->
            <div class="row justify-content-center mt-4">
                <div class="col-md-8 form-container">
                    <h5 class="text-center">Customer Details</h5>
                    <form action="TransactionServlet" method="post">
                     <div class="mb-3">
                            <label for="customerSSN" class="form-label">Customer SSN ID</label>
                            <input type="text" name="customerSSN" class="form-control" id="customerSSN" value="<%= customerSSN %>" placeholder="Enter Customer SSN ID"  readonly>
                            <div class="error-message" id="customerSSNError"></div>
                        </div>
                        <div class="mb-3">
                            <label for="customerName" class="form-label">Customer Name</label>
                            <input type="text" name="customerName" value="<%= rs.getString("name") %>" class="form-control" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="accountId" class="form-label">Account Number</label>
                            <input type="text" name="accountId" value="<%= rs.getString("account_number") %>" class="form-control" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="adhaarCard" class="form-label">Aadhaar Card</label>
                            <input type="text" name="adhaarCard" value="<%= rs.getString("aadhaar_number") %>" class="form-control" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="panCard" class="form-label">PAN Card</label>
                            <input type="text" name="panCard" value="<%= rs.getString("pan_card") %>" class="form-control" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="address" class="form-label">Address</label>
                            <textarea name="address" class="form-control" readonly><%= rs.getString("address") %></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="contactNumber" class="form-label">Contact Number</label>
                            <input type="text" name="contactNumber" value="<%= rs.getString("contact_number") %>" class="form-control" readonly>
                        </div>
                        <!-- Hidden field for SSN ID to be passed to the transaction form -->
                        <input type="hidden" name="customerSSN" value="<%= customerSSN %>">
                        <div class="mb-3 col-md-6">
                            <label for="transactionDate" class="form-label">Date</label>
                            <input type="date" class="form-control" name="transactionDate" id="transactionDate" readonly required>
                            <div class="error-message" id="transactionDateError"></div>
                        </div>
                        <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="transactionMode" class="form-label">Mode of Transaction</label>
                            <select class="form-control" id="transactionMode" name="transactionMode" required>
                                <option value="">Select Mode</option>
                                <option value="Online">Online</option>
                                <option value="Cash">Cash</option>
                                <option value="Cheque">Cheque</option>
                            </select>
                            <div class="error-message" id="transactionModeError"></div>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="transactionType" class="form-label">Credit / Debit</label>
                            <select class="form-control" id="transactionType" name="transactionType" required>
                                <option value="">Select Type</option>
                                <option value="Credit">Credit</option>
                                <option value="Debit">Debit</option>
                            </select>
                            <div class="error-message" id="transactionTypeError"></div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="transactionAmount" class="form-label">Amount of Transaction </label>
                        <input type="number"  min="1" class="form-control" name="transactionAmount" id="transactionAmount" placeholder="Enter Transaction Amount" required>
                        <div class="error-message" id="transactionAmountError"></div>
                    </div>
                    <div class="text-center">
                        <button type="submit" id="submitBtn" class="btn btn-primary w-100">Submit</button>
                        <!-- <button type="button" class="btn btn-primary w-100" onclick="validateForm()">Submit</button> -->
                    </div>
                        
                       <!--  <div class="text-center">
                            <button type="submit" class="btn btn-success w-100">Proceed to Transaction</button>
                        </div> -->
                        
                    </form>
                </div>
            </div>
            
                <!-- <div id="successPopup" class="success-popup">
			        <h5>Transaction Processed Successfully!</h5>
			        <p>Your transaction has been recorded.</p>
			    </div> -->
			    

        <%
                    } else {
        %>
            <!-- Display error message if SSN ID does not exist -->
            <div class="alert alert-danger text-center mt-4">
                <strong>Error:</strong> No customer found with the entered SSN ID.
            </div>
        <%
                    }
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger text-center mt-4'>Database Error: " + e.getMessage() + "</div>");
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (SQLException e) {}
                    if (stmt != null) try { stmt.close(); } catch (SQLException e) {}
                    if (conn != null) try { conn.close(); } catch (SQLException e) {}
                }
            }
        %>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    const today = new Date();
    const formattedDate = today.toISOString().split('T')[0];
   
   	document.getElementById('transactionDate').value = formattedDate;

    
    /* function validateForm() {
    	document.getElementById('successPopup').style.display = 'block'; // Show success popup
	    setTimeout(function () {
	        document.getElementById('successPopup').style.display = 'none'; // Hide success popup after 5 seconds
	        document.getElementById('transactionForm').submit();  // Submit the form
	        document.getElementById('transactionForm').reset();  // Reset the form
	    }, 5000); // Wait for 5 seconds before submitting the form
    } */
    
    // Show respective modal based on the transaction result
   /*  if (status === 'success') {
        var successModal = new bootstrap.Modal(document.getElementById('successModal'));
        successModal.show();
    } else if (status === 'failure') {
        var failureModal = new bootstrap.Modal(document.getElementById('failureModal'));
        failureModal.show();
    } */
    </script>
</body>
</html>