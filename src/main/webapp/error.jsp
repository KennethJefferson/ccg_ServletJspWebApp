<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    error.jsp - Error Page

    This page handles:
    - Security authentication errors
    - HTTP errors (404, 500, etc.)
    - Exception handling

    Configured in web.xml as error page.
--%>
<%
    session.setAttribute("pageTitle", "Error");

    // Get error information
    Integer statusCode = (Integer) request.getAttribute("jakarta.servlet.error.status_code");
    String errorMessage = (String) request.getAttribute("jakarta.servlet.error.message");
    String requestUri = (String) request.getAttribute("jakarta.servlet.error.request_uri");
    Throwable throwable = (Throwable) request.getAttribute("jakarta.servlet.error.exception");

    // Check for login error (from form-based security)
    String loginError = request.getParameter("error");
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Error</h2>

<% if (loginError != null) { %>
    <!-- Login Error -->
    <div class="alert alert-error">
        <strong>Login Failed!</strong>
        <p>Invalid username or password. Please try again.</p>
    </div>

    <div class="card">
        <div class="card-title">Authentication Error</div>
        <p>You need to login to access the admin panel.</p>
        <p>
            <a href="login.jsp" class="btn">Try Again</a>
            <a href="index.jsp" class="btn btn-secondary">Go Home</a>
        </p>
    </div>

<% } else if (statusCode != null) { %>
    <!-- HTTP Error -->
    <div class="alert alert-error">
        <strong>HTTP Error <%= statusCode %></strong>
        <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
            <p><%= errorMessage %></p>
        <% } %>
    </div>

    <div class="card">
        <div class="card-title">Error Details</div>
        <table>
            <tr>
                <th>Property</th>
                <th>Value</th>
            </tr>
            <tr>
                <td>Status Code</td>
                <td><%= statusCode %></td>
            </tr>
            <% if (requestUri != null) { %>
            <tr>
                <td>Requested URI</td>
                <td><%= requestUri %></td>
            </tr>
            <% } %>
            <% if (errorMessage != null) { %>
            <tr>
                <td>Message</td>
                <td><%= errorMessage %></td>
            </tr>
            <% } %>
        </table>
    </div>

    <% if (statusCode == 404) { %>
        <div class="card">
            <div class="card-title">Page Not Found</div>
            <p>The page you're looking for doesn't exist.</p>
            <ul>
                <li>Check the URL for typos</li>
                <li>The page may have been moved or deleted</li>
                <li>Return to the <a href="index.jsp">home page</a></li>
            </ul>
        </div>
    <% } else if (statusCode == 403) { %>
        <div class="card">
            <div class="card-title">Access Denied</div>
            <p>You don't have permission to access this resource.</p>
            <p>Please <a href="login.jsp">login</a> with appropriate credentials.</p>
        </div>
    <% } else if (statusCode == 500) { %>
        <div class="card">
            <div class="card-title">Internal Server Error</div>
            <p>Something went wrong on the server.</p>
            <p>Please try again later or contact the administrator.</p>
        </div>
    <% } %>

<% } else if (throwable != null) { %>
    <!-- Exception -->
    <div class="alert alert-error">
        <strong>An Exception Occurred</strong>
        <p><%= throwable.getClass().getName() %>: <%= throwable.getMessage() %></p>
    </div>

    <div class="card">
        <div class="card-title">Exception Details</div>
        <table>
            <tr>
                <th>Property</th>
                <th>Value</th>
            </tr>
            <tr>
                <td>Exception Type</td>
                <td><%= throwable.getClass().getName() %></td>
            </tr>
            <tr>
                <td>Message</td>
                <td><%= throwable.getMessage() %></td>
            </tr>
            <% if (throwable.getCause() != null) { %>
            <tr>
                <td>Cause</td>
                <td><%= throwable.getCause().getMessage() %></td>
            </tr>
            <% } %>
        </table>
    </div>

<% } else { %>
    <!-- Generic Error -->
    <div class="alert alert-error">
        <strong>An Error Occurred</strong>
        <p>Something went wrong. Please try again.</p>
    </div>
<% } %>

<div class="card">
    <div class="card-title">Need Help?</div>
    <ul>
        <li><a href="index.jsp">Return to Home Page</a></li>
        <li><a href="javascript:history.back()">Go Back</a></li>
        <li><a href="login.jsp">Login</a></li>
    </ul>
</div>

<%@ include file="/fragments/footer.jspf" %>
