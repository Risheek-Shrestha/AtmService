<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Withdraw Money</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background-color: #e6f0ff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .atm-container {
            width: 800px;
            height: 500px;
            margin: 120px auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 0 20px rgba(0,0,0,0.4);
            display: grid;
            grid-template-columns: 1fr 5fr 1fr;
            grid-template-rows: auto 1fr;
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

        .atm-screen {
            grid-column: 2;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 30px;
            background: linear-gradient(to bottom right, #ffffff, #e9f0f5);
            border-radius: 10px;
            box-shadow: inset 0 0 10px rgba(0,0,0,0.2);
        }

        .atm-screen h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #007bff;
        }

        .atm-screen form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .atm-screen label {
            font-weight: 600;
            color: #333;
        }

        .atm-screen input {
            padding: 10px;
            font-size: 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        .atm-screen button {
            margin-top: 10px;
            padding: 10px;
            font-size: 16px;
            font-weight: bold;
            background-color: #ffc107;
            color: black;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        .atm-screen button:hover {
            background-color: #e0a800;
        }

        .back-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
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
        <div class="atm-title">Smart ATM - Withdraw</div>
        <div class="atm-screen">
            <h3>Withdraw Money</h3>
            <form action="withdraw" method="post">
                <label for="acc_no">Account Number</label>
                <input type="text" name="acc_no" id="acc_no" required>

                <label for="amount">Amount to Withdraw</label>
                <input type="text" name="amount" id="amount" required>

                <button type="submit">Withdraw</button>
            </form>
            <div class="back-link">
                <a href="Index.jsp">← Back to ATM Home</a>
            </div>
        </div>
    </div>
</body>
</html>
