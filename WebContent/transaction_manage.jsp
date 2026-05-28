<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction Processing</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: url('media/transactionManager.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #000;
        }

        .navbar {
            background-color: rgba(0, 0, 0, 0.7);
        }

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
<% 
 HttpSession session1 = request.getSession(false);
if(session1 == null || session1.getAttribute("employeeId") == null){
	response.sendRedirect("welcome.html");
}
%>
    <!-- Navbar -->
     <nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="home.jsp">Bank Management System</a>
        <div>
        <a class= "btn btn-light" href="home.jsp">Home</a>
<!--         <button class="btn btn-danger ms-auto" onclick="window.location.href='LogoutServlet'">Logout</button>
 -->        </div>
        
    </div>
</nav>

    <div class="container">
        <h2 class="text-center mt-4 fw-bold text-white">Transaction Processing</h2>
        <div class="row justify-content-center">
            <div class="col-md-8 form-container">
                <form id="transactionForm" action="TransactionServlet" method="post">
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="transactionId" class="form-label">Transaction ID</label>
                            <input type="text" name="transactionId" class="form-control" id="transactionId" placeholder="Enter Transaction ID" required>
                            <div class="error-message" id="transactionIdError"></div>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="customerSSN" class="form-label">Customer SSN ID</label>
                            <input type="text" name="customerSSN" class="form-control" id="customerSSN" placeholder="Enter Customer SSN ID" required>
                            <div class="error-message" id="customerSSNError"></div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="customerName" class="form-label">Customer Name</label>
                            <input type="text" name="customerName" class="form-control" id="customerName" placeholder="Enter Customer Name" required>
                            <div class="error-message" id="customerNameError"></div>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="accountId" class="form-label">Account Number</label>
                            <input type="text" class="form-control" name="accountId" id="accountId" placeholder="Enter Account ID" required>
                            <div class="error-message" id="accountIdError"></div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="adhaarCard" class="form-label">Aadhaar Card No.</label>
                            <input type="text" class="form-control" name="adhaarCard" id="adhaarCard" placeholder="Enter Aadhaar Card Number" required>
                            <div class="error-message" id="adhaarCardError"></div>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="panCard" class="form-label">PAN Card No.</label>
                            <input type="text" class="form-control" id="panCard" name="panCard" placeholder="Enter PAN Card Number" required>
                            <div class="error-message" id="panCardError"></div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="address" class="form-label">Address</label>
                        <textarea class="form-control" id="address" rows="3" name="address" placeholder="Enter Address"></textarea>
                        <div class="error-message" id="addressError"></div>
                    </div>
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="transactionDate" class="form-label">Date</label>
                            <input type="date" class="form-control" name="transactionDate" id="transactionDate" readonly required>
                            <div class="error-message" id="transactionDateError"></div>
                        </div>
                        <div class="mb-3 col-md-6">
                            <label for="contactNumber" class="form-label">Contact Number</label>
                            <input type="text" class="form-control" id="contactNumber" name="contactNumber" placeholder="Enter Contact Number" required>
                            <div class="error-message" id="contactNumberError"></div>
                        </div>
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
                        <label for="transactionAmount" class="form-label">Amount of Transaction (in ₹)</label>
                        <input type="number"  min="1" class="form-control" name="transactionAmount" id="transactionAmount" placeholder="Enter Transaction Amount" required>
                        <div class="error-message" id="transactionAmountError"></div>
                    </div>
                    <div class="text-center">
                        <button type="submit" id="submitBtn" class="btn btn-primary w-100" hidden>Submit</button>
                        <button type="button" class="btn btn-primary w-100" onclick="validateForm()">Submit</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Success Popup -->
    <div id="successPopup" class="success-popup">
        <h5>Transaction Processed Successfully!</h5>
        <p>Your transaction has been recorded.</p>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
   const today = new Date();
   const formattedDate = today.toISOString().split('T')[0];
   document.getElementById('transactionDate').value = formattedDate;
        function validateContactNumber(number) {
            const sameDigitRegex = /^(.)\1+$/;
            const tenDigitRegex = /^\d{10}$/;
            return tenDigitRegex.test(number) && !sameDigitRegex.test(number);
        }
        function validateSSNId(ssnId) {
            // SSN ID should be greater than 10 digits
            return  /^\d{10}$/.test(ssnId);
        }

        function validateAccountNumber(accountNumber) {
            // Account number should be exactly 16 digits
            return /^\d{16}$/.test(accountNumber);
        }

        function validateAadhaarCard(aadhaar) {
            // Aadhaar Card should be exactly 12 digits
            return /^\d{12}$/.test(aadhaar);
        }

        function validatePanCard(panCard) {
            // PAN Card format should be: 5 letters, 4 digits, 1 letter (e.g., ABCDE1234F)
            return /^[A-Z]{5}\d{4}[A-Z]{1}$/.test(panCard);
        }

        function validateName(name) {
            const nameRegex = /^[A-Za-z\s]+$/;
            return nameRegex.test(name);
        }

        function validateDate(date) {
            const today = new Date().toISOString().split('T')[0];
            return date <= today;
        }

        function validateForm() {
            let isValid = true;
            
            const ssnId = document.getElementById('customerSSN').value;
            const ssnError = document.getElementById('customerSSNError');
            if (!validateSSNId(ssnId)) {
                ssnError.textContent = 'SSN ID must be greater than or equal 10 digits.';
                isValid = false;
            } else {
                ssnError.textContent = '';
            }

            const contactNumber = document.getElementById('contactNumber').value;
            const contactError = document.getElementById('contactNumberError');

            if (!validateContactNumber(contactNumber)) {
                contactError.textContent = 'Contact number must be 10 digits and not all same digits.';
                isValid = false;
            } else {
                contactError.textContent = '';
            }
            
            const customerName = document.getElementById('customerName').value;
            const nameError = document.getElementById('customerNameError');
            if (!validateName(customerName)) {
                nameError.textContent = 'Name must not contain numbers.';
                isValid = false;
            } else {
                nameError.textContent = '';
            }

            const transactionDate = document.getElementById('transactionDate').value;
            const dateError = document.getElementById('transactionDateError');
            if (!validateDate(transactionDate)) {
                dateError.textContent = 'Transaction date cannot be in the future.';
                isValid = false;
            } else {
                dateError.textContent = '';
            }
            
            const accountNumber = document.getElementById('accountId').value;
            const accountError = document.getElementById('accountIdError');
            if (!validateAccountNumber(accountNumber)) {
                accountError.textContent = 'Account number must be exactly 16 digits.';
                isValid = false;
            } else {
                accountError.textContent = '';
            }

            const aadhaarCard = document.getElementById('adhaarCard').value;
            const aadhaarError = document.getElementById('adhaarCardError');
            if (!validateAadhaarCard(aadhaarCard)) {
                aadhaarError.textContent = 'Aadhaar Card must be exactly 12 digits.';
                isValid = false;
            } else {
                aadhaarError.textContent = '';
            }

            const panCard = document.getElementById('panCard').value;
            const panCardError = document.getElementById('panCardError');
            if (!validatePanCard(panCard)) {
                panCardError.textContent = 'PAN Card must follow the format: AAAAA9999A (e.g., ABCDE1234F).';
                isValid = false;
            } else {
                panCardError.textContent = '';
            }

            // If validation passes, submit the form
            if (isValid) {
            	document.getElementById('successPopup').style.display = 'block'; // Show success popup

                setTimeout(function () {
                    document.getElementById('successPopup').style.display = 'none'; // Hide success popup after 5 seconds
                    document.getElementById('transactionForm').submit();  // Submit the form
                    document.getElementById('transactionForm').reset();  // Reset the form
                }, 5000); // Wait for 5 seconds before submitting the form
            }
        }
    </script>
</body>

</html>