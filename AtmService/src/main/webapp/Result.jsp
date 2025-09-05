<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.time.*, java.time.format.DateTimeFormatter" %>
<%
    String message = (String) request.getAttribute("message");
    boolean isError = message != null && message.toLowerCase().contains("error");
    String acc_no = (String) request.getAttribute("acc_no");
    String balance = (String) request.getAttribute("balance");

    LocalDateTime now = LocalDateTime.now();
    String formattedTime = now.format(DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a"));
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Transaction Result</title>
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

        .atm-screen {
            grid-column: 2;
            padding: 30px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            background: linear-gradient(to bottom right, #ffffff, #e9f0f5);
            border-radius: 12px;
            box-shadow: inset 0 0 10px rgba(0,0,0,0.2);
        }

        .result-msg {
            font-size: 20px;
            font-weight: bold;
            color: <%= isError ? "#dc3545" : "#28a745" %>; /* Red or Green */
            margin-bottom: 20px;
        }

        .result-details {
            font-size: 16px;
            color: #333;
            margin-bottom: 10px;
        }

        .timestamp {
            font-size: 13px;
            color: #666;
            margin-top: 10px;
        }

        .back-link {
            margin-top: 20px;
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
        <div class="atm-title">Transaction Result</div>
        <div class="atm-screen">
            <div class="result-msg">
                <%= message != null ? message : "Transaction Completed." %>
            </div>

            <% if (acc_no != null) { %>
                <div class="result-details">Account Number: <%= acc_no %></div>
            <% } %>

            <% if (balance != null) { %>
                <div class="result-details">Current Balance: ₹<%= balance %></div>
            <% } %>

            <div class="timestamp">Transaction Time: <%= formattedTime %></div>

            <div class="back-link">
                <a href="Index.jsp">← Back to ATM Home</a>
            </div>
        </div>
    </div>
</body>
</html>
