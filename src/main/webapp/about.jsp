<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    about.jsp - About Page

    Demonstrates:
    - JSP implicit objects (out, session, request, response, application, config, page, pageContext)
    - Session attributes
    - Scriptlet output
    - Cookie management
--%>
<%
    // Set page title for header fragment
    session.setAttribute("pageTitle", "About");

    // Set session attributes for demonstration
    session.setAttribute("address", "Another Street, Number 19");
    session.setAttribute("companyLocation", "New York");
    session.setAttribute("established", "2001");
%>
<%@ include file="/fragments/header.jspf" %>

<h2>About Our Company</h2>

<!-- Using out implicit object -->
<div class="card">
    <div class="card-title">Company Information (Using out.println)</div>
    <%
        out.println("<p>We are located in <strong>" + session.getAttribute("companyLocation") + "</strong>.</p>");
        out.println("<p>Established in <strong>" + session.getAttribute("established") + "</strong>.</p>");
    %>
</div>

<!-- Using session attributes -->
<div class="card">
    <div class="card-title">Session Attributes Demo</div>
    <p>This section demonstrates how session attributes work across pages.</p>

    <table>
        <tr>
            <th>Attribute</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>Address</td>
            <td><%= session.getAttribute("address") %></td>
        </tr>
        <tr>
            <td>Company Location</td>
            <td>${sessionScope.companyLocation}</td>
        </tr>
        <tr>
            <td>Established</td>
            <td>${sessionScope.established}</td>
        </tr>
        <tr>
            <td>Page Title</td>
            <td>${sessionScope.pageTitle}</td>
        </tr>
    </table>

    <p class="alert alert-info">
        <strong>Note:</strong> These session attributes are now available on other pages too!
        Try visiting the <a href="index.jsp">Home Page</a> to see the address attribute displayed there.
    </p>
</div>

<!-- JSP Implicit Objects Reference -->
<div class="card">
    <div class="card-title">JSP Implicit Objects</div>
    <p>JSP provides the following implicit objects that can be used in scriptlets:</p>

    <table>
        <tr>
            <th>Object</th>
            <th>Type</th>
            <th>Description</th>
        </tr>
        <tr>
            <td>request</td>
            <td>HttpServletRequest</td>
            <td>The HTTP request object</td>
        </tr>
        <tr>
            <td>response</td>
            <td>HttpServletResponse</td>
            <td>The HTTP response object</td>
        </tr>
        <tr>
            <td>session</td>
            <td>HttpSession</td>
            <td>The session object for this user</td>
        </tr>
        <tr>
            <td>out</td>
            <td>JspWriter</td>
            <td>Output stream for page content</td>
        </tr>
        <tr>
            <td>application</td>
            <td>ServletContext</td>
            <td>The servlet context (application-wide)</td>
        </tr>
        <tr>
            <td>config</td>
            <td>ServletConfig</td>
            <td>Servlet configuration object</td>
        </tr>
        <tr>
            <td>pageContext</td>
            <td>PageContext</td>
            <td>Context for this page</td>
        </tr>
        <tr>
            <td>page</td>
            <td>Object</td>
            <td>Reference to this page's servlet instance</td>
        </tr>
    </table>
</div>

<!-- Current Request Information -->
<div class="card">
    <div class="card-title">Current Request Information</div>
    <table>
        <tr>
            <th>Property</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>Request Method</td>
            <td><%= request.getMethod() %></td>
        </tr>
        <tr>
            <td>Request URI</td>
            <td><%= request.getRequestURI() %></td>
        </tr>
        <tr>
            <td>Context Path</td>
            <td><%= request.getContextPath() %></td>
        </tr>
        <tr>
            <td>Server Name</td>
            <td><%= request.getServerName() %></td>
        </tr>
        <tr>
            <td>Server Port</td>
            <td><%= request.getServerPort() %></td>
        </tr>
        <tr>
            <td>Protocol</td>
            <td><%= request.getProtocol() %></td>
        </tr>
        <tr>
            <td>Remote Address</td>
            <td><%= request.getRemoteAddr() %></td>
        </tr>
        <tr>
            <td>Session ID</td>
            <td><%= session.getId() %></td>
        </tr>
    </table>
</div>

<!-- Cookie Information -->
<div class="card">
    <div class="card-title">Cookies</div>
    <%
        Cookie[] cookies = request.getCookies();
        if (cookies != null && cookies.length > 0) {
    %>
    <table>
        <tr>
            <th>Name</th>
            <th>Value</th>
            <th>Max Age</th>
        </tr>
        <%
            for (Cookie cookie : cookies) {
        %>
        <tr>
            <td><%= cookie.getName() %></td>
            <td><%= cookie.getValue().length() > 20 ? cookie.getValue().substring(0, 20) + "..." : cookie.getValue() %></td>
            <td><%= cookie.getMaxAge() == -1 ? "Session" : cookie.getMaxAge() + "s" %></td>
        </tr>
        <%
            }
        %>
    </table>
    <%
        } else {
    %>
    <p>No cookies found.</p>
    <%
        }
    %>

    <p style="margin-top: 1rem;">
        <a href="cookieDemo.jsp" class="btn btn-secondary">Cookie Demo Page</a>
    </p>
</div>

<%@ include file="/fragments/footer.jspf" %>
