<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        
		
        .form-container {
            border-radius: 1rem;
            overflow:hidden;
        }

        .login-img {
            border-radius: 1rem 0 0 1rem;
        }

        .card-body {
            padding: 2rem;
        }

        .btn-primary {
            background-color: #6c757d;
            border-color: #6c757d;
        }

        .btn-primary:hover {
            background-color: #5a6268;
            border-color: #545b62;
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
<% 

/*  HttpSession session1 = request.getSession(false); */
/* if(session1 == null || session1.getAttribute("employeeId") == null){
	response.sendRedirect("welcome.html");
} */
response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>
<!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="welcome.html">Bank Management System</a>
        </div>
    </nav>
<section class="vh-100">
    <div class="container py-5 h-100">
        <div class="row d-flex justify-content-center align-items-center h-100">
            <div class="col col-xl-10">
                <div class="card form-container center">
                    <div class="row g-0">
                        <div class="col-md-6 col-lg-5 d-none d-md-block">
                            <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/img1.webp"
                                 alt="Login form" class="img-fluid login-img" />
                        </div>
                        <div class="col-md-6 col-lg-7 d-flex align-items-center">
                            <div class="card-body p-4 p-lg-5 text-black">
                                <form id="loginForm" action="LoginServlet" method="post">
                                    <div class="d-flex align-items-center mb-3 pb-1">
                                        <i class="fas fa-cubes fa-2x me-3" style="color: #ff6219;"></i>
                                        <span class="h1 fw-bold mb-0">Employee Login</span>
                                    </div>
                                    <h5 class="fw-normal mb-3 pb-3" style="letter-spacing: 1px;">Sign into your account</h5>

                                    <div class="form-outline mb-4">
                                        <input type="text" id="employeeId" name="employeeId" maxlength="10"
                                               class="form-control form-control-lg" placeholder="Enter your Employee ID" required />
                                    </div>

                                    <div class="form-outline mb-4">
                                        <input type="password" id="password" name="password" maxlength="30"
                                               class="form-control form-control-lg" placeholder="Enter your password" required />
                                    </div>

                                    <div class="pt-1 mb-4">
                                        <button type="submit" class="btn btn-primary btn-lg btn-block">Login</button>
                                    </div>
                                   <!--  <p class="mb-5 pb-lg-2" style="color: #393f81;">Don't have an account? <a href="register.html"
                                            style="color: #393f81;">Register here</a></p> -->
                                    <a href="#!" class="small text-muted">Terms of use.</a>
                                    <a href="#!" class="small text-muted">Privacy policy</a>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<--<script>
    /*const registeredEmployee = {
        employeeId: "1234567",
        password: "Rishi@123"
    };

    document.getElementById('loginForm').addEventListener('submit', function (event) {
        event.preventDefault();
        const employeeId = document.getElementById('employeeId').value.trim();
        const password = document.getElementById('password').value;

        if (employeeId === registeredEmployee.employeeId && password === registeredEmployee.password) {
            alert("Login successful!");
            window.location.href = "home.html";
        } else {
            alert("Invalid Employee ID or Password!");
        }
    });*/
</script>-->
</body>
</html>