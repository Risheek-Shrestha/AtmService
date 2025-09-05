<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String action = request.getParameter("action");
    String acc_no = request.getParameter("acc_no");

    if ("Create Account".equals(action)) {
        response.sendRedirect("CreateAccount.jsp");
    } else if ("Deposit".equals(action)) {
        response.sendRedirect("Deposit.jsp?acc_no=" + acc_no);
    } else if ("Withdraw".equals(action)) {
        response.sendRedirect("Withdraw.jsp?acc_no=" + acc_no);
    } else if ("Balance Enquiry".equals(action)) {
        response.sendRedirect("Balance.jsp?acc_no=" + acc_no);
    } else {
        response.sendRedirect("Index.jsp");
    }
%>
