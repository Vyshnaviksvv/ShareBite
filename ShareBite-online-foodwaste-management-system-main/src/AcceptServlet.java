package src;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AcceptServlet")
public class AcceptServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // JSP nunchi vachina donation ID ni tiskuntunnam
        String id = request.getParameter("id");

        try {
            Connection con = DBConnection.getConnection();
            // Status ni Pending nunchi Picked ki update chesthunnam
            String query = "UPDATE donations SET status='Picked' WHERE id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, Integer.parseInt(id));

            int result = ps.executeUpdate();
            if (result > 0) {
                // Success ayyaka thirigi NGO Dashboard ki vellipovali
                response.sendRedirect("ngo_dashboard.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}