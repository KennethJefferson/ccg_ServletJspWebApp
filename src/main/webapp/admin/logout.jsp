<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%--
    admin/logout.jsp - Logout Handler

    Demonstrates:
    - Session invalidation
    - Cookie removal (optional)
    - Redirect after logout
--%>
<%
    // Invalidate the session
    session.invalidate();

    // Redirect to home page with message
    response.sendRedirect("../index.jsp?message=You have been logged out successfully");
%>
