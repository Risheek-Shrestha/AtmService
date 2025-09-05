<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ATM Machine</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .atm-container {
            width: 800px;
            height: 500px;
            margin: 120px auto 60px auto;
            background: rgba(255, 255, 255, 0.9);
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

        .atm-screen {
            margin: 20px;
            padding: 25px;
            background: linear-gradient(to bottom right, #ffffff, #e9f0f5);
            border-radius: 10px;
            box-shadow: inset 0 0 10px rgba(0,0,0,0.2);
            color: #333;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .bank-logo {
            font-size: 28px;
            font-weight: bold;
            color: #007bff;
            margin-bottom: 20px;
        }

        .typing {
            font-size: 18px;
            color: #333;
            width: 100%;
            overflow: hidden;
            white-space: nowrap;
            border-right: 2px solid #333;
            animation: typing 3s steps(40, end), blink 0.75s step-end infinite;
        }

        @keyframes typing {
            from { width: 0 }
            to { width: 100% }
        }

        @keyframes blink {
            from, to { border-color: transparent }
            50% { border-color: #333 }
        }

        .atm-buttons {
            display: flex;
            flex-direction: column;
            justify-content: space-evenly;
            padding: 15px 10px;
        }

        .atm-button {
            border: none;
            padding: 12px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 10px;
            cursor: pointer;
            margin: 10px 0;
            color: white;
            transition: all 0.3s ease;
        }

        .btn-deposit    { background-color: #28a745; }   
        .btn-withdraw   { background-color: #ffc107; }   
        .btn-balance    { background-color: #17a2b8; }   
        .btn-create     { background-color: #dc3545; }  

        .atm-button:hover {
            transform: scale(1.05);
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <form action="atmActionRouter.jsp" method="post">
        <div class="atm-container">
            <!-- Title -->
            <div class="atm-title">Welcome to Smart ATM</div>

            <!-- Left Buttons -->
            <div class="atm-buttons">
                <button class="atm-button btn-deposit" type="submit" name="action" value="Deposit">Deposit</button>
                <button class="atm-button btn-withdraw" type="submit" name="action" value="Withdraw">Withdraw</button>
            </div>

            <!-- Screen -->
            <div class="atm-screen">
                <div class="bank-logo">🏦 SmartBank</div>
                <p class="typing">Welcome to Smart ATM. Please select your transaction.</p>
            </div>

            <!-- Right Buttons -->
            <div class="atm-buttons">
                <button class="atm-button btn-balance" type="submit" name="action" value="Balance Enquiry">Balance</button>
                <button class="atm-button btn-create" type="submit" name="action" value="Create Account">New Account</button>
            </div>
        </div>
    </form>
</body>
</html>
