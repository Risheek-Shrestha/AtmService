import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/withdraw")
public class WithdrawServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    try {
	        String acc = request.getParameter("acc_no");
	        double amount = Double.parseDouble(request.getParameter("amount"));

	        Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/bank", "root", "root");
	        PreparedStatement pst = con.prepareStatement("SELECT balance FROM employee WHERE acc_no = ?");
	        pst.setString(1, acc);
	        ResultSet rs = pst.executeQuery();

	        if (rs.next()) {
	            double currentBalance = rs.getDouble("balance");

	            if (amount > currentBalance) {
	                request.setAttribute("message", "Error: Insufficient balance.");
	            } else {
	                double updatedBalance = currentBalance - amount;
	                pst = con.prepareStatement("UPDATE employee SET balance = ? WHERE acc_no = ?");
	                pst.setDouble(1, updatedBalance);
	                pst.setString(2, acc);
	                pst.executeUpdate();

	                request.setAttribute("message", "Amount withdrawn successfully.");
	                request.setAttribute("acc_no", acc);
	                request.setAttribute("balance", String.valueOf(updatedBalance));
	            }
	        } else {
	            request.setAttribute("message", "Error: Account not found.");
	        }

	        request.getRequestDispatcher("Result.jsp").forward(request, response);
	    } catch (Exception e) {
	        request.setAttribute("message", "Error: " + e.getMessage());
	        request.getRequestDispatcher("Result.jsp").forward(request, response);
	    }
	}

}
