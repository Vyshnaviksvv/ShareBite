package src;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {
    
    public SignupServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Form nunchi data teesukovadam
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // Console lo check cheyadaniki (Tomcat Black Window lo kanipisthundi)
        System.out.println("Signup Attempt: " + name + " | " + email + " | " + role);

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnection.getConnection();
            if (con == null) {
                System.out.println("Error: Database Connection is NULL!");
                return;
            }

            String sql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, role);

            int result = ps.executeUpdate();

            if (result > 0) {
                System.out.println("SUCCESS: User saved to database.");
                // Details store ayyaka login page ki velthundi
                response.sendRedirect("login.html");
            } else {
                System.out.println("FAILURE: Database didn't save the user.");
                response.getWriter().println("Signup Failed! Please try again.");
            }

        } catch (SQLException e) {
            System.out.println("SQL Error: " + e.getMessage());
            e.printStackTrace(); // Idi Tomcat console lo full error chupisthundi
            response.getWriter().println("Database Error: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Connections close cheyadam marchipoku
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
    }
}