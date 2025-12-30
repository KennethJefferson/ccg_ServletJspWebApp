<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="servlet.jsp.tutorial.com.Customer" %>
<%--
    loginLast.jsp - Login Processing Page

    Demonstrates:
    - Form parameter handling
    - Session attribute storage
    - Response redirect
    - Creating and storing JavaBeans
    - Conditional logic in JSP
--%>
<%
    // Get GSM parameter from form
    String gsm = request.getParameter("gsm");

    // Check if GSM is valid
    if (gsm != null && !gsm.isEmpty()) {
        // Log to console for debugging
        System.out.println("Login attempt with GSM: " + gsm);

        // Validate GSM (demo: valid GSM is 567)
        if ("567".equals(gsm) || "123".equals(gsm)) {
            // Create customer object
            Customer customer = new Customer();
            customer.setId(1);
            customer.setName("John");
            customer.setSurname("Doe");
            customer.setEmail("john.doe@example.com");
            customer.setPhone(gsm);

            // Store customer in session
            session.setAttribute("customer", customer);
            session.setAttribute("loggedIn", true);

            // Redirect to admin dashboard
            response.sendRedirect("admin/dashboard.jsp");
            return; // Important: stop processing after redirect
        } else {
            // Invalid GSM - redirect with error message
            response.sendRedirect("loginLast.jsp?message=User not found");
            return;
        }
    }

    // Set page title
    session.setAttribute("pageTitle", "Login Status");
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Login Status</h2>

<%
    // Display error message if present
    String message = request.getParameter("message");
    if (message != null && !message.isEmpty()) {
%>
    <div class="alert alert-error">
        <strong>Error:</strong> <%= message %>
    </div>
<%
    }
%>

<div class="card">
    <div class="card-title">Login Required</div>
    <p>Please provide valid credentials to access the admin area.</p>

    <form action="loginLast.jsp" method="post">
        <div class="form-group">
            <label for="gsm">GSM Number:</label>
            <input type="text" id="gsm" name="gsm" required placeholder="Enter GSM (e.g., 567)">
        </div>
        <button type="submit" class="btn">Login</button>
    </form>

    <p style="margin-top: 1rem;">
        <small>Demo GSM: <strong>567</strong> or <strong>123</strong></small>
    </p>
</div>

<div class="card">
    <div class="card-title">How This Works</div>
    <ol>
        <li>User enters GSM number in the form</li>
        <li>Form submits to this page (loginLast.jsp)</li>
        <li>Page validates the GSM number</li>
        <li>If valid (567 or 123):
            <ul>
                <li>Creates a Customer JavaBean</li>
                <li>Stores customer in session</li>
                <li>Redirects to admin/dashboard.jsp</li>
            </ul>
        </li>
        <li>If invalid: Redirects back with error message</li>
    </ol>
</div>

<p><a href="index.jsp">&larr; Back to Home</a></p>

<%@ include file="/fragments/footer.jspf" %>
