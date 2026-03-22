<%@ page import="java.sql.*, src.DBConnection" %>
<%
    // Session check - Login avvakapothe login page ki pampisthundi
    String ngoName = (String) session.getAttribute("userName");
    if (session.getAttribute("userEmail") == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pickup History | ShareBite</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { display: flex; height: 100vh; background-color: #f4f7f6; }
        
        /* Sidebar */
        .sidebar { width: 250px; background-color: #2c3e50; color: white; display: flex; flex-direction: column; }
        .sidebar h2 { padding: 20px; text-align: center; background: #1a252f; font-size: 20px; }
        .sidebar a { padding: 15px 20px; color: #bdc3c7; text-decoration: none; display: flex; align-items: center; }
        .sidebar a:hover { background: #34495e; color: white; }
        .sidebar a i { margin-right: 10px; }
        .active { background: #27ae60 !important; color: white !important; }

        /* Main Content */
        .main-content { flex: 1; overflow-y: auto; padding: 20px; }
        header { padding-bottom: 20px; border-bottom: 1px solid #ddd; margin-bottom: 30px; }
        
        .history-container { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        table th, table td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        table th { background-color: #f8f9fa; color: #2c3e50; }
        
        .badge-success { background: #d4edda; color: #155724; padding: 5px 10px; border-radius: 5px; font-size: 12px; font-weight: bold; }
    </style>
</head>
<body>

    <div class="sidebar">
        <h2>SHAREBITE</h2>
        <a href="ngo_dashboard.jsp"><i class="fas fa-home"></i> Available Food</a>
        <a href="ngo_history.jsp" class="active"><i class="fas fa-history"></i> Picked History</a>
        <a href="logout.jsp" style="margin-top: auto; background: #c0392b; color: white;"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>

    <div class="main-content">
        <header>
            <h1>Your Pickup History</h1>
            <p>List of all successful food collections completed by you.</p>
        </header>

        <div class="history-container">
            <h3>Completed Pickups</h3>
            <table>
                <thead>
                    <tr>
                        <th>Food Item</th>
                        <th>Quantity</th>
                        <th>Donor Name</th>
                        <th>Address</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    Connection con = null;
                    try {
                        con = DBConnection.getConnection();
                        // Query: Kevalam 'Picked' status unnavive chupisthundhi
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM donations WHERE status='Picked' ORDER BY id DESC");
                        ResultSet rs = ps.executeQuery();
                        
                        boolean hasData = false;
                        while(rs.next()) {
                            hasData = true;
                %>
                    <tr>
                        <td><strong><%= rs.getString("food_item") %></strong></td>
                        <td><%= rs.getString("quantity") %></td>
                        <td><%= rs.getString("donor_name") %></td>
                        <td><%= rs.getString("address") %></td>
                        <td><span class="badge-success"><i class="fas fa-check-circle"></i> Picked Up</span></td>
                    </tr>
                <% 
                        }
                        if(!hasData) {
                            out.println("<tr><td colspan='5' style='text-align:center; padding: 20px; color: #7f8c8d;'>No history found yet. Accept a donation to see it here!</td></tr>");
                        }
                    } catch(Exception e) {
                        e.printStackTrace();
                    } finally {
                        if(con != null) con.close();
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>