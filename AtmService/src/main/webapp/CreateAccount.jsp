<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Account</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #e6f0ff;
        }

        .atm-container {
            width: 800px;
            height: 500px;
            margin: 120px auto 60px auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 0 20px rgba(0,0,0,0.4);
            display: grid;
            grid-template-columns: 1fr 5fr 1fr;
            grid-template-rows: auto 1fr;
            overflow: hidden;
        }

        .atm-title {
            grid-column: 1 / span 3;
            text-align: center;
            padding: 15px;
            background-color: #007bff;
            color: white;
            font-size: 26px;
            font-weight: bold;
        }

        .atm-form {
            grid-column: 2;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px 20px;
            padding: 25px 40px;
        }

        .atm-form label {
            display: block;
            font-weight: 600;
            margin-bottom: 4px;
            font-size: 14px;
            color: #333;
        }

        .atm-form input {
            width: 100%;
            padding: 8px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        .full-width {
            grid-column: 1 / span 2;
        }

        .atm-form button {
            grid-column: 1 / span 2;
            margin-top: 10px;
            background-color: #28a745;
            color: white;
            padding: 10px;
            font-size: 15px;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .atm-form button:hover {
            background-color: #218838;
        }

        .back-link {
            grid-column: 1 / span 2;
            text-align: center;
            font-size: 14px;
            margin-top: 5px;
        }

        .back-link a {
            color: #007bff;
            text-decoration: none;
        }

        .back-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="atm-container">
        <div class="atm-title">Smart ATM - Create Account</div>
        <form class="atm-form" action="createAccount" method="post">
            <div>
                <label>First Name</label>
                <input type="text" name="fname" required>
            </div>
            <div>
                <label>Last Name</label>
                <input type="text" name="lname" required>
            </div>
            <div>
                <label>Phone Number</label>
                <input type="text" name="phone" required>
            </div>
            <div>
                <label>Aadhar Number</label>
                <input type="text" name="aadhar" required>
            </div>
            <div>
                <label>City</label>
                <input type="text" name="city" required>
            </div>
            <div>
                <label>Pin Code</label>
                <input type="text" name="pin" required>
            </div>
            <div class="full-width">
                <label>Initial Deposit</label>
                <input type="text" name="balance" required>
            </div>
            <button type="submit">Create Account</button>
            <div class="back-link">
                <a href="Index.jsp">← Back to ATM Home</a>
            </div>
        </form>
    </div>
</body>
</html>
