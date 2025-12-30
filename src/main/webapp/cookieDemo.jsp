<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%--
    cookieDemo.jsp - Cookie Management Demo

    Demonstrates:
    - Creating cookies
    - Reading cookies
    - Deleting cookies
    - Cookie properties (max age, path, etc.)
--%>
<%
    session.setAttribute("pageTitle", "Cookie Demo");

    // Handle form actions
    String action = request.getParameter("action");

    if ("create".equals(action)) {
        // Create a new cookie
        String cookieName = request.getParameter("cookieName");
        String cookieValue = request.getParameter("cookieValue");
        String maxAgeStr = request.getParameter("maxAge");

        if (cookieName != null && !cookieName.isEmpty()) {
            Cookie newCookie = new Cookie(cookieName, cookieValue);

            if (maxAgeStr != null && !maxAgeStr.isEmpty()) {
                try {
                    int maxAge = Integer.parseInt(maxAgeStr);
                    newCookie.setMaxAge(maxAge);
                } catch (NumberFormatException e) {
                    // Use default (session cookie)
                }
            }

            newCookie.setPath(request.getContextPath() + "/");
            response.addCookie(newCookie);
            request.setAttribute("message", "Cookie '" + cookieName + "' created!");
            request.setAttribute("messageType", "success");
        }
    } else if ("delete".equals(action)) {
        // Delete a cookie
        String cookieToDelete = request.getParameter("cookieName");
        if (cookieToDelete != null) {
            Cookie deleteCookie = new Cookie(cookieToDelete, "");
            deleteCookie.setMaxAge(0);
            deleteCookie.setPath(request.getContextPath() + "/");
            response.addCookie(deleteCookie);
            request.setAttribute("message", "Cookie '" + cookieToDelete + "' deleted!");
            request.setAttribute("messageType", "success");
        }
    } else if ("createLanguage".equals(action)) {
        // Create the language cookie from transcript demo
        Cookie languageCookie = new Cookie("language", "English");
        languageCookie.setMaxAge(60 * 60 * 24 * 365); // 1 year
        languageCookie.setPath(request.getContextPath() + "/");
        response.addCookie(languageCookie);
        request.setAttribute("message", "Language cookie created (1 year expiry)!");
        request.setAttribute("messageType", "success");
    }
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Cookie Management Demo</h2>

<%
    String message = (String) request.getAttribute("message");
    String messageType = (String) request.getAttribute("messageType");
    if (message != null) {
%>
    <div class="alert alert-<%= messageType %>">
        <%= message %>
    </div>
<%
    }
%>

<!-- Current Cookies -->
<div class="card">
    <div class="card-title">Current Cookies</div>

    <%
        Cookie[] cookies = request.getCookies();
        if (cookies != null && cookies.length > 0) {
    %>
    <table>
        <tr>
            <th>Name</th>
            <th>Value</th>
            <th>Max Age</th>
            <th>Action</th>
        </tr>
        <%
            for (Cookie cookie : cookies) {
        %>
        <tr>
            <td><%= cookie.getName() %></td>
            <td>
                <%
                    String value = cookie.getValue();
                    if (value.length() > 30) {
                        out.print(value.substring(0, 30) + "...");
                    } else {
                        out.print(value);
                    }
                %>
            </td>
            <td><%= cookie.getMaxAge() == -1 ? "Session" : cookie.getMaxAge() + " seconds" %></td>
            <td>
                <form action="cookieDemo.jsp" method="post" style="display: inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="cookieName" value="<%= cookie.getName() %>">
                    <button type="submit" class="btn btn-secondary" style="padding: 5px 10px; font-size: 0.8rem;">Delete</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
    </table>
    <%
        } else {
    %>
    <p>No cookies found. Create one below!</p>
    <%
        }
    %>
</div>

<!-- Create Cookie Form -->
<div class="card">
    <div class="card-title">Create New Cookie</div>

    <form action="cookieDemo.jsp" method="post">
        <input type="hidden" name="action" value="create">

        <div class="form-group">
            <label for="cookieName">Cookie Name:</label>
            <input type="text" id="cookieName" name="cookieName" required placeholder="e.g., username">
        </div>

        <div class="form-group">
            <label for="cookieValue">Cookie Value:</label>
            <input type="text" id="cookieValue" name="cookieValue" required placeholder="e.g., john_doe">
        </div>

        <div class="form-group">
            <label for="maxAge">Max Age (seconds):</label>
            <input type="number" id="maxAge" name="maxAge" placeholder="Leave empty for session cookie">
            <br><small>Examples: 60 (1 min), 3600 (1 hour), 86400 (1 day), 31536000 (1 year)</small>
        </div>

        <button type="submit" class="btn">Create Cookie</button>
    </form>
</div>

<!-- Quick Actions -->
<div class="card">
    <div class="card-title">Quick Actions</div>

    <form action="cookieDemo.jsp" method="post" style="display: inline;">
        <input type="hidden" name="action" value="createLanguage">
        <button type="submit" class="btn btn-secondary">Create Language Cookie (1 year)</button>
    </form>
</div>

<!-- Cookie Information -->
<div class="card">
    <div class="card-title">About Cookies</div>

    <h4>Cookie Properties:</h4>
    <table>
        <tr>
            <th>Property</th>
            <th>Description</th>
        </tr>
        <tr>
            <td>Name</td>
            <td>Unique identifier for the cookie</td>
        </tr>
        <tr>
            <td>Value</td>
            <td>Data stored in the cookie</td>
        </tr>
        <tr>
            <td>Max-Age</td>
            <td>Lifetime in seconds (-1 = session cookie)</td>
        </tr>
        <tr>
            <td>Path</td>
            <td>URL path where cookie is sent</td>
        </tr>
        <tr>
            <td>Domain</td>
            <td>Domain where cookie is valid</td>
        </tr>
        <tr>
            <td>Secure</td>
            <td>Only send over HTTPS</td>
        </tr>
        <tr>
            <td>HttpOnly</td>
            <td>Not accessible via JavaScript</td>
        </tr>
    </table>

    <h4>Java Cookie Example:</h4>
    <pre style="background: #f4f4f4; padding: 10px; border-radius: 4px; overflow-x: auto;">
// Create cookie
Cookie cookie = new Cookie("language", "English");
cookie.setMaxAge(60 * 60 * 24 * 365); // 1 year
cookie.setPath("/");
response.addCookie(cookie);

// Read cookies
Cookie[] cookies = request.getCookies();
for (Cookie c : cookies) {
    String name = c.getName();
    String value = c.getValue();
}

// Delete cookie (set maxAge to 0)
Cookie deleteCookie = new Cookie("language", "");
deleteCookie.setMaxAge(0);
response.addCookie(deleteCookie);</pre>
</div>

<p>
    <a href="about.jsp">&larr; Back to About</a> |
    <a href="index.jsp">Home</a>
</p>

<%@ include file="/fragments/footer.jspf" %>
