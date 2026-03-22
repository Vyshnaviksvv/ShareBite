package src;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/DonateServlet")
public class DonateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // Session nunchi Name lakkuntunnam
        String dName = (String) session.getAttribute("userName");
        
        // Form nunchi data lakkuntunnam
        String food = request.getParameter("foodItem");
        String qty = request.getParameter("quantity");
        String addr = request.getParameter("address");

        if (dName == null) {
            response.sendRedirect("login.html");
            return;
        }

        try {
            Connection con = DBConnection.getConnection();
            // Nee table columns: donor_name, food_item, quantity, address, status
            String query = "INSERT INTO donations (donor_name, food_item, quantity, address, status) VALUES (?, ?, ?, ?, 'Pending')";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, dName);
            ps.setString(2, food);
            ps.setString(3, qty);
            ps.setString(4, addr);

            int result = ps.executeUpdate();
            if (result > 0) {
                // Success ayithe dashboard ki redirect
                response.sendRedirect("donor_dashboard.jsp?msg=success");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}