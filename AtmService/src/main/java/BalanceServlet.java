import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/balance")
public class BalanceServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    try {
	        String acc = request.getParameter("acc_no");

	        Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/bank", "root", "root");
	        PreparedStatement pst = con.prepareStatement("SELECT balance FROM employee WHERE acc_no = ?");
	        pst.setString(1, acc);
	        ResultSet rs = pst.executeQuery();

	        if (rs.next()) {
	            double balance = rs.getDouble("balance");

	            request.setAttribute("message", "Balance enquiry successful.");
	            request.setAttribute("acc_no", acc);
	            request.setAttribute("balance", String.valueOf(balance));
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
