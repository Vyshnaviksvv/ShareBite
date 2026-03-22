package src;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/ViewDonationsServlet")
public class ViewDonationsServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try{

Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM donations");

response.setContentType("text/html");
PrintWriter out = response.getWriter();

out.println("<h2>Available Donations</h2>");

while(rs.next()){
out.println("Food: "+rs.getString("food_category")+"<br>");
out.println("Meals: "+rs.getInt("meals")+"<br>");
out.println("Location: "+rs.getString("location")+"<br><br>");
}

} catch(Exception e){
e.printStackTrace();
}
}
}

