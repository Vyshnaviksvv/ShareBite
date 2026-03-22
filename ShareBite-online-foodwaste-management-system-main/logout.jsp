<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session ni purthiga clear chesthundhi
    session.invalidate(); 
    // Thirigi login page ki pampisthundhi
    response.sendRedirect("login.html");
%>