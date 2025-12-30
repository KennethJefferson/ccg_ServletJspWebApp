# Usage Guide - Servlet JSP Tutorial Web Application

This guide provides detailed instructions for using each feature of the application.

## Table of Contents

1. [Getting Started](#getting-started)
2. [Basic Servlet Demo](#basic-servlet-demo)
3. [JSP Pages](#jsp-pages)
4. [Session Management](#session-management)
5. [JSTL Tags](#jstl-tags)
6. [Database Operations](#database-operations)
7. [File Upload](#file-upload)
8. [Cookie Management](#cookie-management)
9. [Security Features](#security-features)
10. [URL Filtering](#url-filtering)

---

## Getting Started

### Starting the Application

1. **Using Eclipse:**
   - Right-click project → Run As → Run on Server
   - Select Apache Tomcat 10.1
   - Application opens at: http://localhost:8080/Project_ServletJspWebApp/

2. **Using Maven:**
   ```bash
   mvn clean package
   # Deploy WAR file to Tomcat webapps directory
   ```

### Default URLs

| Page | URL |
|------|-----|
| Home | http://localhost:8080/Project_ServletJspWebApp/ |
| About | http://localhost:8080/Project_ServletJspWebApp/about.jsp |
| Servlet | http://localhost:8080/Project_ServletJspWebApp/ourServlet |
| Database | http://localhost:8080/Project_ServletJspWebApp/name.jsp |
| Upload | http://localhost:8080/Project_ServletJspWebApp/uploadFiles.jsp |
| Admin | http://localhost:8080/Project_ServletJspWebApp/admin/dashboard.jsp |

---

## Basic Servlet Demo

### Accessing the Servlet

Navigate to: `/ourServlet`

### What You'll See

1. **Dynamic HTML Generation** - Content created using PrintWriter
2. **Styled Card Component** - CSS styling applied inline
3. **Data Table** - List rendered as HTML table
4. **Navigation Links** - Links to other pages

### Code Highlights

```java
@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    response.setContentType("text/html;charset=UTF-8");
    PrintWriter out = response.getWriter();
    out.println("<html><body>...");
}
```

---

## JSP Pages

### Index Page (index.jsp)

The home page demonstrates:

- **JSP Scriptlets** - Java code inside `<% %>`
- **Expression Language** - `${variable}` syntax
- **JSTL Tags** - `<c:forEach>`, `<c:if>`
- **Login Forms** - Two authentication methods

### About Page (about.jsp)

Demonstrates JSP implicit objects:

- `request` - HTTP request
- `response` - HTTP response
- `session` - User session
- `out` - Output writer
- `application` - Servlet context
- `config` - Servlet config
- `pageContext` - Page context

---

## Session Management

### Setting Session Attributes

```jsp
<%
    session.setAttribute("address", "123 Main St");
    session.setAttribute("username", "john");
%>
```

### Reading Session Attributes

```jsp
<!-- Using Scriptlet -->
<%= session.getAttribute("address") %>

<!-- Using EL -->
${sessionScope.address}
```

### Session Lifecycle

1. Created when user first accesses site
2. Persists across page navigations
3. Expires after 30 minutes of inactivity
4. Invalidated on logout

### Demo Flow

1. Visit `/about.jsp` - Sets session attributes
2. Visit `/index.jsp` - Session data displayed
3. Visit `/admin/logout.jsp` - Session invalidated

---

## JSTL Tags

### Setup

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sql" uri="jakarta.tags.sql" %>
```

### Core Tags

```jsp
<!-- Set variable -->
<c:set var="greeting" value="Hello" scope="page"/>

<!-- Output -->
<c:out value="${greeting}"/>

<!-- Conditional -->
<c:if test="${user != null}">
    Welcome, ${user.name}!
</c:if>

<!-- Choose/When/Otherwise -->
<c:choose>
    <c:when test="${score >= 90}">Grade: A</c:when>
    <c:when test="${score >= 80}">Grade: B</c:when>
    <c:otherwise>Grade: C</c:otherwise>
</c:choose>

<!-- Loop -->
<c:forEach var="item" items="${list}" varStatus="status">
    ${status.count}: ${item}
</c:forEach>
```

---

## Database Operations

### Configure Database Connection

Edit `name.jsp` and update the database URL:

```jsp
<sql:setDataSource
    var="ds"
    driver="org.hsqldb.jdbcDriver"
    url="jdbc:hsqldb:file:D:/db/mydb"
    user="SA"
    password=""
    scope="application"/>
```

### Create Database

Using HyperSQL Database Manager:

```sql
-- Create table
CREATE TABLE customer (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    surname VARCHAR(100)
);

-- Insert test data
INSERT INTO customer VALUES (1, 'John', 'Doe');
INSERT INTO customer VALUES (2, 'Jane', 'Smith');
```

### Query Data

```jsp
<sql:query var="result" dataSource="${ds}">
    SELECT id, name, surname FROM customer
</sql:query>

<c:forEach var="row" items="${result.rows}">
    ${row.id} - ${row.name} ${row.surname}
</c:forEach>
```

---

## File Upload

### Using the Upload Form

1. Navigate to `/uploadFiles.jsp`
2. Click "Choose Files"
3. Select one or more files
4. Click "Upload"

### Constraints

- Maximum file size: 5 MB
- Supported types: Any
- Upload location: D:/uploads

### Handling in Servlet

```java
@MultipartConfig(maxFileSize = 10485760)
public class UploadFilesServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response) {
        Collection<Part> parts = request.getParts();

        for (Part part : parts) {
            String fileName = part.getSubmittedFileName();
            long size = part.getSize();

            if (size > MAX_SIZE) continue;

            try (InputStream is = part.getInputStream();
                 FileOutputStream fos = new FileOutputStream(file)) {
                // Write file...
            }
        }
    }
}
```

---

## Cookie Management

### Access Cookie Demo

Navigate to `/cookieDemo.jsp`

### Features

1. **View All Cookies** - See name, value, expiry
2. **Create Cookies** - Custom name, value, max age
3. **Delete Cookies** - Remove specific cookies
4. **Language Cookie** - Quick-create demo cookie

### Cookie Code Examples

```java
// Create
Cookie cookie = new Cookie("theme", "dark");
cookie.setMaxAge(86400); // 1 day
response.addCookie(cookie);

// Read
Cookie[] cookies = request.getCookies();
for (Cookie c : cookies) {
    if ("theme".equals(c.getName())) {
        String theme = c.getValue();
    }
}

// Delete
Cookie cookie = new Cookie("theme", "");
cookie.setMaxAge(0);
response.addCookie(cookie);
```

---

## Security Features

### Session-Based Authentication

Current implementation uses session attributes for login:

1. Enter GSM `567` on home page
2. System creates Customer bean
3. Stores customer in session
4. Redirects to admin dashboard

### Form-Based Security (Optional)

To enable container-managed security:

1. **Uncomment web.xml security sections**

2. **Configure Tomcat users** (conf/tomcat-users.xml):
   ```xml
   <tomcat-users>
       <role rolename="admin"/>
       <user username="admin" password="admin123" roles="admin"/>
   </tomcat-users>
   ```

3. **Form Requirements**:
   - Action: `j_security_check`
   - Username field: `j_username`
   - Password field: `j_password`

---

## URL Filtering

### How It Works

The `URLFilter` class intercepts requests to `/admin/*` and:

1. Logs the requested URI
2. Optionally removes `.jsp` extension
3. Redirects to clean URL

### Configuration (web.xml)

```xml
<filter>
    <filter-name>urlFilter</filter-name>
    <filter-class>servlet.jsp.tutorial.com.URLFilter</filter-class>
</filter>
<filter-mapping>
    <filter-name>urlFilter</filter-name>
    <url-pattern>/admin/*</url-pattern>
</filter-mapping>
```

### Filter Code

```java
@Override
public void doFilter(ServletRequest request,
                     ServletResponse response,
                     FilterChain chain) {

    String uri = httpRequest.getRequestURI();
    int lastIndex = uri.lastIndexOf(".jsp");

    if (lastIndex > 0) {
        String newUri = uri.substring(0, lastIndex);
        httpResponse.sendRedirect(newUri);
        return;
    }

    chain.doFilter(request, response);
}
```

---

## Troubleshooting

### Common Issues

1. **404 on servlet** - Check web.xml mappings
2. **Database error** - Update path in name.jsp
3. **Upload fails** - Check name="file" attribute
4. **Session lost** - Check cookie settings

### Debug Tips

- Check Tomcat console for logs
- Use `System.out.println()` in servlets
- Verify JAR files in WEB-INF/lib
- Clear browser cookies if session issues

---

## Next Steps

1. Add more database operations (INSERT, UPDATE, DELETE)
2. Implement real password hashing
3. Add AJAX functionality
4. Create REST API endpoints
5. Add unit tests
