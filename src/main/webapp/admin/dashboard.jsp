<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="servlet.jsp.tutorial.com.Customer" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    admin/dashboard.jsp - Admin Dashboard

    Demonstrates:
    - Protected admin area
    - Session-based authentication check
    - Displaying JavaBean data from session
    - Logout functionality
--%>
<%
    session.setAttribute("pageTitle", "Admin Dashboard");

    // Check if user is logged in
    Customer customer = (Customer) session.getAttribute("customer");
    Boolean loggedIn = (Boolean) session.getAttribute("loggedIn");

    if (customer == null || loggedIn == null || !loggedIn) {
        // Not logged in - redirect to login
        response.sendRedirect("../index.jsp?message=Please login to access admin panel");
        return;
    }
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Welcome to Admin Panel</h2>

<div class="alert alert-success">
    <strong>Welcome, <%= customer.getName() %>!</strong>
    You have successfully logged in to the admin dashboard.
</div>

<!-- User Information Card -->
<div class="card">
    <div class="card-title">User Information</div>
    <table>
        <tr>
            <th>Property</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>ID</td>
            <td><%= customer.getId() %></td>
        </tr>
        <tr>
            <td>Name</td>
            <td><%= customer.getName() %></td>
        </tr>
        <tr>
            <td>Surname</td>
            <td><%= customer.getSurname() %></td>
        </tr>
        <tr>
            <td>Full Name</td>
            <td><%= customer.getFullName() %></td>
        </tr>
        <tr>
            <td>Email</td>
            <td><%= customer.getEmail() != null ? customer.getEmail() : "Not set" %></td>
        </tr>
        <tr>
            <td>Phone</td>
            <td><%= customer.getPhone() != null ? customer.getPhone() : "Not set" %></td>
        </tr>
    </table>
</div>

<!-- Session Information Card -->
<div class="card">
    <div class="card-title">Session Information</div>
    <table>
        <tr>
            <th>Property</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>Session ID</td>
            <td><%= session.getId() %></td>
        </tr>
        <tr>
            <td>Created</td>
            <td><%= new java.util.Date(session.getCreationTime()) %></td>
        </tr>
        <tr>
            <td>Last Accessed</td>
            <td><%= new java.util.Date(session.getLastAccessedTime()) %></td>
        </tr>
        <tr>
            <td>Max Inactive Interval</td>
            <td><%= session.getMaxInactiveInterval() %> seconds</td>
        </tr>
        <tr>
            <td>Is New Session</td>
            <td><%= session.isNew() ? "Yes" : "No" %></td>
        </tr>
    </table>
</div>

<!-- Admin Actions -->
<div class="card">
    <div class="card-title">Admin Actions</div>
    <ul>
        <li><a href="../name.jsp">View Database Records</a></li>
        <li><a href="../uploadFiles.jsp">Upload Files</a></li>
        <li><a href="../about.jsp">View Session Attributes</a></li>
        <li><a href="logout.jsp">Logout</a></li>
    </ul>
</div>

<!-- Quick Stats (Demo) -->
<div class="card">
    <div class="card-title">Quick Stats (Demo)</div>
    <div style="display: flex; gap: 20px; flex-wrap: wrap;">
        <div style="background: #667eea; color: white; padding: 20px; border-radius: 8px; text-align: center; min-width: 150px;">
            <h3>42</h3>
            <p>Users</p>
        </div>
        <div style="background: #764ba2; color: white; padding: 20px; border-radius: 8px; text-align: center; min-width: 150px;">
            <h3>128</h3>
            <p>Orders</p>
        </div>
        <div style="background: #28a745; color: white; padding: 20px; border-radius: 8px; text-align: center; min-width: 150px;">
            <h3>$12,450</h3>
            <p>Revenue</p>
        </div>
        <div style="background: #dc3545; color: white; padding: 20px; border-radius: 8px; text-align: center; min-width: 150px;">
            <h3>3</h3>
            <p>Issues</p>
        </div>
    </div>
</div>

<p>
    <a href="logout.jsp" class="btn" style="background: #dc3545;">Logout</a>
    <a href="../index.jsp" class="btn btn-secondary">Back to Home</a>
</p>

<%@ include file="/fragments/footer.jspf" %>
