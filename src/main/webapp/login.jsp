<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%--
    login.jsp - Security Login Page

    This page is used for form-based authentication configured in web.xml.
    The form action must be "j_security_check" with specific input names.

    Note: For form-based security to work, you need:
    1. Security constraints in web.xml
    2. Tomcat realm configuration (users/roles)
    3. login-config element in web.xml
--%>
<%
    session.setAttribute("pageTitle", "Login Required");
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Login Required</h2>

<div class="alert alert-info">
    You must log in to access the requested resource.
</div>

<div class="card">
    <div class="card-title">Container-Managed Security Login</div>

    <p>This form is configured for J2EE container-managed security.</p>

    <!--
        For form-based authentication:
        - action must be "j_security_check"
        - username field must be named "j_username"
        - password field must be named "j_password"
    -->
    <form action="j_security_check" method="post">
        <div class="form-group">
            <label for="j_username">Username:</label>
            <input type="text" id="j_username" name="j_username" required>
        </div>
        <div class="form-group">
            <label for="j_password">Password:</label>
            <input type="password" id="j_password" name="j_password" required>
        </div>
        <button type="submit" class="btn">Login</button>
    </form>
</div>

<div class="card">
    <div class="card-title">Application Login (Alternative)</div>

    <p>Or use the application's own login system:</p>

    <form action="loginLast.jsp" method="post">
        <div class="form-group">
            <label for="gsm">GSM Number:</label>
            <input type="text" id="gsm" name="gsm" required placeholder="Enter GSM (e.g., 567)">
        </div>
        <button type="submit" class="btn btn-secondary">Login with GSM</button>
    </form>
</div>

<div class="card">
    <div class="card-title">Setting Up Container-Managed Security</div>

    <h4>1. Configure web.xml:</h4>
    <pre style="background: #f4f4f4; padding: 10px; border-radius: 4px; overflow-x: auto;">
&lt;security-constraint&gt;
    &lt;web-resource-collection&gt;
        &lt;web-resource-name&gt;Admin Area&lt;/web-resource-name&gt;
        &lt;url-pattern&gt;/admin/*&lt;/url-pattern&gt;
    &lt;/web-resource-collection&gt;
    &lt;auth-constraint&gt;
        &lt;role-name&gt;admin&lt;/role-name&gt;
    &lt;/auth-constraint&gt;
&lt;/security-constraint&gt;

&lt;login-config&gt;
    &lt;auth-method&gt;FORM&lt;/auth-method&gt;
    &lt;form-login-config&gt;
        &lt;form-login-page&gt;/login.jsp&lt;/form-login-page&gt;
        &lt;form-error-page&gt;/error.jsp&lt;/form-error-page&gt;
    &lt;/form-login-config&gt;
&lt;/login-config&gt;</pre>

    <h4>2. Configure Tomcat's tomcat-users.xml:</h4>
    <pre style="background: #f4f4f4; padding: 10px; border-radius: 4px; overflow-x: auto;">
&lt;tomcat-users&gt;
    &lt;role rolename="admin"/&gt;
    &lt;user username="admin"
          password="admin123"
          roles="admin"/&gt;
&lt;/tomcat-users&gt;</pre>
</div>

<p><a href="index.jsp">&larr; Back to Home</a></p>

<%@ include file="/fragments/footer.jspf" %>
