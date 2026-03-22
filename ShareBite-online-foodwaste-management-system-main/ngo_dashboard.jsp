<%@ page import="java.sql.*, src.DBConnection" %>
<%
    String ngoName = (String) session.getAttribute("userName");
    String ngoEmail = (String) session.getAttribute("userEmail");

    if (ngoEmail == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>NGO Dashboard | ShareBite</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { display: flex; height: 100vh; background-color: #f4f7f6; }
        
        /* Sidebar Styles */
        .sidebar { width: 250px; background-color: #2c3e50; color: white; display: flex; flex-direction: column; }
        .sidebar h2 { padding: 25px; text-align: center; background: #1a252f; color: #27ae60; letter-spacing: 1px; }
        
        .nav-links { flex: 1; margin-top: 10px; }
        .sidebar a { padding: 15px 20px; color: #bdc3c7; text-decoration: none; display: flex; align-items: center; transition: 0.3s; }
        .sidebar a i { margin-right: 12px; width: 20px; text-align: center; }
        
        .sidebar a:hover { background: #34495e; color: #27ae60; }
        .active { background: #27ae60 !important; color: white !important; font-weight: bold; border-left: 5px solid #2ecc71; }

        /* Logout Button - Professional Green */
        .logout-btn { 
            background: #27ae60 !important; 
            color: white !important; 
            margin: 15px; 
            border-radius: 8px; 
            justify-content: center; 
            font-weight: bold;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
        .logout-btn:hover { background: #219150 !important; transform: translateY(-2px); }

        /* Main Content */
        .main-content { flex: 1; padding: 30px; overflow-y: auto; }
        header { padding-bottom: 20px; border-bottom: 2px solid #e0e0e0; margin-bottom: 30px; }
        header h1 { color: #2c3e50; font-size: 28px; }
        header p { color: #7f8c8d; margin-top: 5px; }

        /* Grid & Cards */
        .food-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 25px; }
        .food-card { 
            background: white; 
            padding: 25px; 
            border-radius: 12px; 
            box-shadow: 0 6px 15px rgba(0,0,0,0.05); 
            border-top: 5px solid #27ae60; 
            transition: 0.3s;
        }
        .food-card:hover { transform: translateY(-5s); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .food-card h3 { color: #2c3e50; margin-bottom: 12px; font-size: 20px; border-bottom: 1px solid #eee; padding-bottom: 10px; }
        .food-card p { margin-bottom: 8px; color: #555; font-size: 14px; }
        .food-card p strong { color: #2c3e50; }

        .accept-btn { 
            display: block; 
            text-align: center;
            margin-top: 15px; 
            padding: 12px; 
            background: #27ae60; 
            color: white; 
            text-decoration: none; 
            border-radius: 6px; 
            font-weight: bold; 
            transition: 0.3s;
        }
        .accept-btn:hover { background: #219150; box-shadow: 0 4px 8px rgba(39, 174, 96, 0.3); }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>SHAREBITE</h2>
        
        <div class="nav-links">
            <a href="ngo_dashboard.jsp" class="active"><i class="fas fa-home"></i> Available Food</a>
            <a href="ngo_history.jsp"><i class="fas fa-history"></i> Picked History</a>
            <a href="profile.jsp"><i class="fas fa-user"></i> My Profile</a>
        </div>

        <a href="logout.jsp" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>

    <div class="main-content">
        <header>
            <h1>Welcome, <%= ngoName %>!</h1>
            <p>Ready to save some food? Here is what's available near you:</p>
        </header>

        <div class="food-grid">
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM donations WHERE status='Pending' ORDER BY id DESC");
                    ResultSet rs = ps.executeQuery();
                    boolean hasFood = false;
                    while(rs.next()) {
                        hasFood = true;
            %>
            <div class="food-card">
                <h3><i class="fas fa-utensils"></i> <%= rs.getString("food_item") %></h3>
                <p><strong><i class="fas fa-layer-group"></i> Quantity:</strong> <%= rs.getString("quantity") %></p>
                <p><strong><i class="fas fa-user"></i> Donor:</strong> <%= rs.getString("donor_name") %></p>
                <p><strong><i class="fas fa-map-marker-alt"></i> Address:</strong> <%= rs.getString("address") %></p>
                <a href="AcceptServlet?id=<%= rs.getInt("id") %>" class="accept-btn">Accept Pickup</a>
            </div>
            <%
                    }
                    if(!hasFood) {
                        out.println("<div style='grid-column: 1/-1; text-align: center; padding: 50px; color: #7f8c8d;'>");
                        out.println("<i class='fas fa-info-circle' style='font-size: 40px; margin-bottom: 10px;'></i>");
                        out.println("<h2>No pending donations at the moment.</h2></div>");
                    }
                } catch(Exception e) { e.printStackTrace(); }
            %>
        </div>
    </div>
</body>
</html>