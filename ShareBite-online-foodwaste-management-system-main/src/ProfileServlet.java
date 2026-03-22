package src;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

HttpSession session = request.getSession(false);

if(session == null){
response.sendRedirect("login.html");
return;
}

String email = (String) session.getAttribute("userEmail");

try{

Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=?");
ps.setString(1,email);

ResultSet rs = ps.executeQuery();

response.setContentType("text/html");
PrintWriter out = response.getWriter();

if(rs.next()){
out.println("<h2>My Profile</h2>");
out.println("Name: "+rs.getString("name")+"<br>");
out.println("Email: "+rs.getString("email")+"<br>");
out.println("Role: "+rs.getString("role")+"<br>");
}

} catch(Exception e){
e.printStackTrace();
}
}
}