<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    index.jsp - Home Page

    Demonstrates:
    - JSP scriptlets
    - Dynamic list rendering
    - Login form
    - Session attributes
    - Expression Language (EL)
    - JSP include directive
--%>
<%
    // Set page title for header fragment
    session.setAttribute("pageTitle", "Welcome to Our Company");

    // Create a sample list for demonstration
    List<String> list = Arrays.asList("One", "Two", "Three", "Four", "Five");
    pageContext.setAttribute("list", list);
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Welcome to the Servlet and JSP Tutorial</h2>

<p>This application demonstrates various Servlet and JSP concepts including:</p>
<ul>
    <li>Servlet request/response handling</li>
    <li>JSP scriptlets and expression language</li>
    <li>Session management</li>
    <li>JSTL core and SQL tags</li>
    <li>File uploads</li>
    <li>URL filtering</li>
    <li>Form-based security</li>
</ul>

<!-- Display message if present -->
<%
    String message = request.getParameter("message");
    if (message != null && !message.isEmpty()) {
%>
    <div class="alert alert-info">
        <%= message %>
    </div>
<%
    }
%>

<!-- Display session address if set -->
<c:if test="${not empty sessionScope.address}">
    <div class="card">
        <div class="card-title">Session Data</div>
        <p>Address from session: ${sessionScope.address}</p>
    </div>
</c:if>

<!-- Dynamic List Table using Scriptlet -->
<div class="card">
    <div class="card-title">Dynamic List (Scriptlet)</div>
    <table>
        <tr>
            <th>#</th>
            <th>Value</th>
        </tr>
        <%
            int index = 1;
            for (String item : list) {
        %>
        <tr>
            <td><%= index++ %></td>
            <td><%= item %></td>
        </tr>
        <%
            }
        %>
    </table>
</div>

<!-- Dynamic List Table using JSTL -->
<div class="card">
    <div class="card-title">Dynamic List (JSTL)</div>
    <table>
        <tr>
            <th>#</th>
            <th>Value</th>
        </tr>
        <c:forEach var="item" items="${list}" varStatus="status">
            <tr>
                <td>${status.count}</td>
                <td>${item}</td>
            </tr>
        </c:forEach>
    </table>
</div>

<!-- Login Form -->
<div class="card">
    <div class="card-title">Login Form</div>
    <p>Enter GSM number <strong>567</strong> for demo login:</p>

    <form action="loginLast.jsp" method="post">
        <div class="form-group">
            <label for="gsm">GSM Number:</label>
            <input type="text" id="gsm" name="gsm" required placeholder="Enter GSM (e.g., 567)">
        </div>
        <button type="submit" class="btn">Login with GSM</button>
    </form>

    <hr style="margin: 1.5rem 0;">

    <p>Or login with username/password (admin/admin123):</p>

    <form action="login" method="post">
        <div class="form-group">
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" placeholder="Enter username">
        </div>
        <div class="form-group">
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" placeholder="Enter password">
        </div>
        <button type="submit" class="btn">Login</button>
    </form>
</div>

<!-- Quick Navigation -->
<div class="card">
    <div class="card-title">Quick Navigation</div>
    <ul>
        <li><a href="ourServlet">Basic Servlet Demo</a></li>
        <li><a href="about.jsp">About Page (Session Demo)</a></li>
        <li><a href="name.jsp">Database Query Demo</a></li>
        <li><a href="uploadFiles.jsp">File Upload Demo</a></li>
        <li><a href="admin/dashboard.jsp">Admin Dashboard</a></li>
    </ul>
</div>

<%@ include file="/fragments/footer.jspf" %>
