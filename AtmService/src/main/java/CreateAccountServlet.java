import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.*;

@WebServlet("/createAccount")
public class CreateAccountServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String emp_fname = request.getParameter("fname");
            String emp_lname = request.getParameter("lname");
            long phone = Long.parseLong(request.getParameter("phone"));
            long aadhar = Long.parseLong(request.getParameter("aadhar"));
            String city = request.getParameter("city");
            int pin = Integer.parseInt(request.getParameter("pin"));
            double balance = Double.parseDouble(request.getParameter("balance"));

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3307/bank", "root", "root");

            // Insert into employee table
            String sql = "INSERT INTO bank.employee(emp_fname, emp_lname, phone, aadhar, city, pin, balance) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, emp_fname);
            pst.setString(2, emp_lname);
            pst.setLong(3, phone);
            pst.setLong(4, aadhar);
            pst.setString(5, city);
            pst.setInt(6, pin);
            pst.setDouble(7, balance);
            pst.addBatch();
            pst.executeBatch();
            pst.close();

            // Get latest account_no from account table
            Statement stmt = con.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM account ORDER BY account_no DESC LIMIT 1");
            long acc_no = -1;

            if (rs.next()) {
                acc_no = rs.getLong("account_no");

                // Update employee table with account number
                pst = con.prepareStatement("UPDATE employee SET acc_no = ? WHERE aadhar = ?");
                pst.setLong(1, acc_no);
                pst.setLong(2, aadhar);
                pst.executeUpdate();
                pst.close();
            }

            rs.close();
            stmt.close();

            if (acc_no != -1) {
                request.setAttribute("message", "Account created successfully.");
                request.setAttribute("acc_no", String.valueOf(acc_no));
                request.setAttribute("balance", String.valueOf(balance));
            } else {
                request.setAttribute("message", "Error: Account number not generated.");
            }

            request.getRequestDispatcher("Result.jsp").forward(request, response);

        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("Result.jsp").forward(request, response);
        }
    }
}
