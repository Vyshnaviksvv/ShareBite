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
import java.sql.ResultSet;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String selectedRole = request.getParameter("role"); 

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                System.out.println("Database Connection Failed!");
                return;
            }
            
            // Step 1: Kevalam email tho user ni vethukuthunnam
            String query = "SELECT * FROM users WHERE email=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String dbPassword = rs.getString("password");
                String dbRole = rs.getString("role");

                // Step 2: Password check chesthunnam
                if (!dbPassword.equals(password)) {
                    response.sendRedirect("login.html?error=invalid_password");
                } 
                // Step 3: Role check chesthunnam
                else if (!dbRole.equalsIgnoreCase(selectedRole)) {
                    response.sendRedirect("login.html?error=invalid_role");
                } 
                // Step 4: Anni correct unte Session create chesthunnam
                else {
                    HttpSession session = request.getSession();
                    session.setAttribute("userName", rs.getString("name"));
                    session.setAttribute("userEmail", rs.getString("email"));
                    session.setAttribute("userRole", dbRole); 
                    
                    if(dbRole.equalsIgnoreCase("donor")) {
                        response.sendRedirect("donor_dashboard.jsp");
                    } else {
                        response.sendRedirect("ngo_dashboard.jsp");
                    }
                }
            } else {
                // Email-id database lo lekapothe
                response.sendRedirect("login.html?error=user_not_found");
            }
        } catch(Exception e) { 
            e.printStackTrace(); 
            response.sendRedirect("login.html?error=server");
        }
    }
}