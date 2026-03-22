<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, src.DBConnection" %>
<%
    // 1. Session nunchi data lakkuntunnam
    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
    String userRole = (String) session.getAttribute("userRole");

    // Oka vela session lo values null unte direct ga login ki pampisthundhi
    if (userEmail == null) {
        response.sendRedirect("login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Professional Profile | ShareBite</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: #f0f2f5; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        
        .profile-card { background: white; width: 380px; border-radius: 20px; box-shadow: 0 15px 35px rgba(0,0,0,0.15); overflow: hidden; text-align: center; }
        
        /* Banner & Avatar */
        .header-bg { background: linear-gradient(135deg, #27ae60, #11998e); height: 120px; position: relative; }
        .user-avatar { width: 100px; height: 100px; background: white; border-radius: 50%; display: flex; justify-content: center; align-items: center; margin: -50px auto 10px; border: 5px solid white; box-shadow: 0 5px 15px rgba(0,0,0,0.1); position: relative; z-index: 1; }
        .user-avatar i { font-size: 50px; color: #27ae60; }

        .profile-content { padding: 15px 30px 40px; }
        .profile-content h2 { color: #2c3e50; font-size: 24px; margin-bottom: 5px; text-transform: capitalize; }
        
        .role-tag { background: #e8f5e9; color: #27ae60; padding: 5px 15px; border-radius: 20px; font-size: 12px; font-weight: bold; text-transform: uppercase; letter-spacing: 1px; }
        
        .info-section { margin-top: 30px; border-top: 1px solid #eee; padding-top: 20px; }
        
        .info-box { display: flex; align-items: center; background: #f8f9fa; padding: 15px; border-radius: 12px; margin-bottom: 20px; text-align: left; }
        .info-box i { font-size: 20px; color: #27ae60; margin-right: 15px; }
        .info-box div label { display: block; font-size: 11px; color: #7f8c8d; font-weight: bold; text-transform: uppercase; }
        .info-box div span { font-size: 15px; color: #34495e; font-weight: 500; }

        .btn-group { display: flex; gap: 10px; }
        .btn { flex: 1; padding: 12px; border-radius: 10px; font-weight: bold; text-decoration: none; transition: 0.3s; font-size: 14px; border: none; cursor: pointer; }
        .btn-back { background: #27ae60; color: white; }
        .btn-back:hover { background: #219150; transform: translateY(-2px); }
        .btn-logout { background: #fdf2f2; color: #e74c3c; border: 1px solid #fadbd8; }
        .btn-logout:hover { background: #e74c3c; color: white; }
    </style>
</head>
<body>

    <div class="profile-card">
        <div class="header-bg"></div>
        <div class="user-avatar">
            <i class="fas fa-user-circle"></i>
        </div>
        
        <div class="profile-content">
            <h2><%= userName != null ? userName : "Guest User" %></h2>
            <span class="role-tag"><%= userRole != null ? userRole : "Role Not Assigned" %></span>
            
            <div class="info-section">
                <div class="info-box">
                    <i class="fas fa-id-card"></i>
                    <div>
                        <label>Full Name</label>
                        <span><%= userName %></span>
                    </div>
                </div>

                <div class="info-box">
                    <i class="fas fa-envelope"></i>
                    <div>
                        <label>Email Address</label>
                        <span><%= userEmail %></span>
                    </div>
                </div>
            </div>

            <div class="btn-group">
                <a href="<%= "NGO".equalsIgnoreCase(userRole) ? "ngo_dashboard.jsp" : "donor_dashboard.jsp" %>" class="btn btn-back">
                    <i class="fas fa-arrow-left"></i> Dashboard
                </a>
                <a href="logout.jsp" class="btn btn-logout">Logout</a>
            </div>
        </div>
    </div>

</body>
</html>