<%@ page import="java.sql.*, src.DBConnection" %>
<%
    // Session nunchi details lakkuntunnam
    String donorName = (String) session.getAttribute("userName");
    String donorEmail = (String) session.getAttribute("userEmail");

    if (donorEmail == null) {
        response.sendRedirect("login.html");
        return;
    }

    int totalDonations = 0;
    int pendingPickups = 0;

    Connection con = null;
    try {
        con = DBConnection.getConnection();
        
        // 1. Total Donations count
        PreparedStatement psCount = con.prepareStatement("SELECT COUNT(*) FROM donations WHERE donor_name=?");
        psCount.setString(1, donorName);
        ResultSet rsCount = psCount.executeQuery();
        if(rsCount.next()) totalDonations = rsCount.getInt(1);

        // 2. Pending Pickups count
        PreparedStatement psPending = con.prepareStatement("SELECT COUNT(*) FROM donations WHERE donor_name=? AND status='Pending'");
        psPending.setString(1, donorName);
        ResultSet rsPending = psPending.executeQuery();
        if(rsPending.next()) pendingPickups = rsPending.getInt(1);

%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donor Dashboard | ShareBite</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { display: flex; height: 100vh; background-color: #f4f7f6; }
        
        .sidebar { width: 250px; background-color: #2c3e50; color: white; display: flex; flex-direction: column; }
        .sidebar h2 { padding: 20px; text-align: center; background: #1a252f; font-size: 20px; }
        .sidebar a { padding: 15px 20px; color: #bdc3c7; text-decoration: none; transition: 0.3s; display: flex; align-items: center; }
        .sidebar a:hover { background: #34495e; color: white; }
        .sidebar a i { margin-right: 10px; }
        .active { background: #27ae60 !important; color: white !important; }

        .main-content { flex: 1; overflow-y: auto; padding: 20px; }
        header { display: flex; justify-content: space-between; align-items: center; padding-bottom: 20px; border-bottom: 1px solid #ddd; }
        
        .stats-container { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-top: 20px; }
        .card { background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); text-align: center; }
        .card i { font-size: 30px; color: #27ae60; margin-bottom: 10px; }
        .card h3 { font-size: 24px; color: #2c3e50; }
        .card p { color: #7f8c8d; }

        .recent-donations { margin-top: 30px; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        table th, table td { padding: 12px; text-align: left; border-bottom: 1px solid #eee; }
        table th { background-color: #f8f9fa; color: #2c3e50; }
        
        .status-btn { padding: 5px 10px; border-radius: 5px; font-size: 12px; font-weight: bold; text-transform: capitalize; }
        .pending { background: #ffeaa7; color: #d35400; }
        .picked { background: #55efc4; color: #00b894; }
    </style>
</head>
<body>

    <div class="sidebar">
        <h2>SHAREBITE</h2>
        <a href="donor_dashboard.jsp" class="active"><i class="fas fa-home"></i> Dashboard</a>
        <a href="donate_food.jsp"><i class="fas fa-plus-circle"></i> Donate Food</a>
        <a href="#"><i class="fas fa-history"></i> History</a>
        <a href="profile.jsp"><i class="fas fa-user"></i> Profile</a>
       <a href="logout.jsp" style="margin-top: auto; background: #20911c; color: white;">
    <i class="fas fa-sign-out-alt"></i> Logout
</a>
    </div>

    <div class="main-content">
        <header>
            <h1>Welcome, <%= donorName %>!</h1>
            <a href="donate_food.jsp" style="padding: 10px 20px; background: #20911c; color: white; border: none; border-radius: 5px; cursor: pointer; text-decoration: none;">
                <i class="fas fa-plus"></i> New Donation
            </a>
        </header>

        <div class="stats-container">
            <div class="card">
                <i class="fas fa-hand-holding-heart"></i>
                <h3><%= totalDonations %></h3>
                <p>Total Donations</p>
            </div>
            <div class="card">
                <i class="fas fa-users"></i>
                <h3><%= totalDonations * 5 %></h3> <p>People Fed</p>
            </div>
            <div class="card">
                <i class="fas fa-clock"></i>
                <h3><%= pendingPickups %></h3>
                <p>Pending Pickups</p>
            </div>
        </div>

        <div class="recent-donations">
            <h3>Your Recent Donations</h3>
            <table>
                <thead>
                    <tr>
                        <th>Food Item</th>
                        <th>Quantity</th>
                        <th>Address</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    // 3. Database nunchi live donations lakkosthunnam
                    PreparedStatement psTable = con.prepareStatement("SELECT * FROM donations WHERE donor_name=? ORDER BY id DESC");
                    psTable.setString(1, donorName);
                    ResultSet rsTable = psTable.executeQuery();
                    
                    boolean hasData = false;
                    while(rsTable.next()) {
                        hasData = true;
                %>
                    <tr>
                        <td><%= rsTable.getString("food_item") %></td>
                        <td><%= rsTable.getString("quantity") %></td>
                        <td><%= rsTable.getString("address") %></td>
                        <td>
                            <span class="status-btn <%= rsTable.getString("status").toLowerCase() %>">
                                <%= rsTable.getString("status") %>
                            </span>
                        </td>
                    </tr>
                <% 
                    }
                    if(!hasData) {
                %>
                    <tr><td colspan="4" style="text-align:center;">No donations yet. Start sharing!</td></tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>
<%
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(con != null) con.close();
    }
%>