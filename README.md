# Bank Management System

![Java 8](https://img.shields.io/badge/Java-8-orange)
![Servlet 3.1](https://img.shields.io/badge/Servlet-3.1-blue)
![Tomcat 9](https://img.shields.io/badge/Tomcat-9-yellow)
![Apache Derby 10.14](https://img.shields.io/badge/Apache%20Derby-10.14-green)

A Java web application for running basic bank operations: registering customers and employees, processing deposits and withdrawals, and managing loan requests. It is built with servlets and JSP, and stores its data in an embedded Apache Derby database.

## Contents

- [Features](#features)
- [Tech stack](#tech-stack)
- [Setup](#setup)
- [First login](#first-login)
- [Project structure](#project-structure)
- [Endpoints](#endpoints)
- [Known limitations](#known-limitations)

## Features

| Role | Can do |
| --- | --- |
| Manager | Register employees, plus everything an employee can do |
| Employee | Register, update and delete customers; credit or debit accounts; create, edit and delete loan requests |
| Customer | Register an account; view transactions using SSN ID and date of birth |

## Tech stack

- Java 8, Servlet 3.1 and JSP
- Apache Tomcat 9
- Apache Derby 10.14.2.0 (embedded, JAR included in `WebContent/WEB-INF/lib`)
- HTML, JavaScript and Bootstrap (loaded from a CDN)

## Setup

You need JDK 8 or later, Tomcat 9, and Eclipse IDE for Enterprise Java and Web Developers. Tomcat 10 and later will not work, because the code uses the `javax.servlet` packages.

### 1. Import the project

```bash
git clone https://github.com/akshit-phonsa/Bank-Management-System.git
```

In Eclipse, choose **File > Import > Existing Projects into Workspace** and select the cloned folder. Then open **Properties > Java Build Path > Libraries** and:

- remove the `C:/temp/derby-10.14.2.0.jar` entry (the bundled JAR is used instead)
- point the JRE and Tomcat entries at your own installations

### 2. Set the database path

The database location is hard-coded. Search the project for `D:\\Users\\2733044\\MyDB` and replace it with a path on your machine, such as `/Users/you/MyDB`. It appears in 14 servlets in `src/com/controller` and in `WebContent/fetchCustomer.jsp`.

### 3. Create the tables

Derby creates the database on first connection, but not the tables. Download the [Derby 10.14.2.0 binary distribution](https://db.apache.org/derby/releases/release-10.14.2.0.html), start its `ij` tool, and connect using the same path:

```sql
CONNECT 'jdbc:derby:/Users/you/MyDB;create=true';
```

Then run the following. Use this schema rather than the `createTableQuery` and `sqlQuery` files, which are incomplete and don't match the current code.

<details>
<summary>Database schema</summary>

```sql
CREATE TABLE employees (
    id INT GENERATED ALWAYS AS IDENTITY (START WITH 100, INCREMENT BY 1) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    contact_number VARCHAR(10) NOT NULL,
    address VARCHAR(255)
);

CREATE TABLE Customers (
    id INT GENERATED ALWAYS AS IDENTITY (START WITH 1000, INCREMENT BY 1) PRIMARY KEY,
    ssn_id BIGINT NOT NULL UNIQUE,
    name VARCHAR(50) NOT NULL,
    account_number VARCHAR(15) NOT NULL UNIQUE,
    ifsc_code VARCHAR(11) NOT NULL,
    account_balance DECIMAL(10, 2) NOT NULL,
    aadhaar_number VARCHAR(12) NOT NULL UNIQUE,
    pan_card VARCHAR(10) NOT NULL UNIQUE,
    dob DATE NOT NULL,
    gender VARCHAR(10) NOT NULL CHECK (gender IN ('Male', 'Female', 'Other')),
    marital_status VARCHAR(10) NOT NULL CHECK (marital_status IN ('Single', 'Married', 'Divorced')),
    email VARCHAR(100) NOT NULL UNIQUE,
    contact_number VARCHAR(10) NOT NULL,
    address VARCHAR(255) NOT NULL
);

CREATE TABLE Transactions (
    transaction_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_ssn VARCHAR(255),
    customer_name VARCHAR(255),
    account_id VARCHAR(255),
    adhaar_card VARCHAR(255),
    pan_card VARCHAR(255),
    address VARCHAR(255),
    transaction_date DATE,
    contact_number VARCHAR(15),
    transaction_mode VARCHAR(255),
    transaction_type VARCHAR(255),
    transaction_amount DECIMAL(10, 2)
);

CREATE TABLE LoanRequests (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customerSSN VARCHAR(10) NOT NULL,
    customerName VARCHAR(100) NOT NULL,
    employerName VARCHAR(100),
    employerAddress VARCHAR(255),
    email VARCHAR(100) NOT NULL,
    contactNumber VARCHAR(10) NOT NULL,
    address VARCHAR(255),
    maritalStatus VARCHAR(10),
    occupation VARCHAR(100),
    loanAmount DECIMAL(12, 2) NOT NULL,
    loanDuration INT NOT NULL
);
```

</details>

Type `exit;` to close `ij` before starting Tomcat. Embedded Derby allows only one process to open the database at a time.

### 4. Run it

Right-click the project, choose **Run As > Run on Server**, and select Tomcat 9. The app opens at <http://localhost:8080/BankManagement/>.

## First login

1. Log in as manager with ID `admin` and password `Password@123`. These are set in `ManagerLoginServlet.java`.
2. Open **Employee Management** and register an employee. Note the employee ID it returns.
3. Log out, then log in as that employee with the ID and password.

## Project structure

```text
src/com/controller/    Servlets for logins, customers, transactions and loans
WebContent/            HTML and JSP pages (welcome.html is the entry page)
WebContent/media/      Images
WebContent/WEB-INF/    web.xml and the Derby JAR
doc/                   Generated Javadoc
```

## Endpoints

Paths are relative to `/BankManagement`.

| Area | Path | Purpose |
| --- | --- | --- |
| Login | `/ManagerLoginServlet` | Log in as manager |
| | `/LoginServlet` | Log in as employee |
| | `/LogoutServlet` | End the session |
| Employees | `/registerEmployee` | Register an employee |
| Customers | `/registerCustomer` | Register a customer |
| | `/SearchCustomerServlet` | Find a customer to update |
| | `/UpdateCustomerServlet` | Save customer changes |
| | `/SearchDeleteCustomer` | Find a customer to delete |
| | `/DeleteCustomer` | Delete a customer |
| Transactions | `/TransactionServlet` | Credit or debit an account |
| | `/CustomerValidationServlet` | Check a customer's SSN ID and date of birth, then load their transactions |
| Loans | `/LoanRequestServlet` | Create a loan request |
| | `/SearchLoanUpdate` | Find a loan request to update |
| | `/updateLoanServlet` | Save loan request changes |
| | `/SearchLoanDelete` | Find a loan request to delete |
| | `/deleteLoanServlet` | Delete a loan request |

## Known limitations

This is a learning project and is not safe for real customer data:

- Employee passwords are stored in plain text, and the manager login is hard-coded.
- Only some pages check for a login. The servlets do not, so they can be called directly.
- A balance update and its transaction record are saved separately, so a failure between them leaves the two out of step.
- Loans are looked up by customer SSN ID, so editing or deleting one affects all of that customer's loans.
