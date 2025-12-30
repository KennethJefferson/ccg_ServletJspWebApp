# CLAUDE.md - AI Assistant Instructions

This file provides context for AI assistants working on this project.

## Project Overview

This is a **Java Servlet and JSP Tutorial Web Application** demonstrating fundamental concepts of Java web development using the Jakarta EE platform.

## Technology Stack

- **Java 17+** - Language version
- **Jakarta Servlet 6.0** - Web servlet API
- **Jakarta Server Pages 3.1** - JSP API
- **Jakarta JSTL 3.0** - Standard Tag Library
- **HyperSQL DB 2.7.1** - Embedded database
- **Apache Tomcat 10.1+** - Web server
- **Maven** - Build tool

## Project Structure

```
Project_ServletJspWebApp/
├── src/main/java/servlet/jsp/tutorial/com/
│   ├── OurServlet.java          # Basic servlet demo
│   ├── Customer.java            # JavaBean for customer data
│   ├── LoginServlet.java        # Login handling
│   ├── UploadFilesServlet.java  # File upload handling
│   └── URLFilter.java           # URL filtering
├── src/main/webapp/
│   ├── WEB-INF/
│   │   └── web.xml              # Deployment descriptor
│   ├── fragments/
│   │   ├── header.jspf          # Header fragment
│   │   └── footer.jspf          # Footer fragment
│   ├── admin/
│   │   ├── dashboard.jsp        # Admin panel
│   │   └── logout.jsp           # Logout handler
│   ├── index.jsp                # Home page
│   ├── about.jsp                # About page
│   ├── loginLast.jsp            # Login processor
│   ├── name.jsp                 # Database demo
│   ├── uploadFiles.jsp          # Upload form
│   ├── cookieDemo.jsp           # Cookie management
│   ├── login.jsp                # Security login
│   └── error.jsp                # Error page
├── src/main/resources/
│   └── first.html               # Static resource
├── pom.xml                      # Maven configuration
├── README.md                    # Project documentation
├── USAGE.md                     # Usage guide
└── CHANGELOG.md                 # Version history
```

## Key Concepts Demonstrated

### 1. Servlets
- Extending `HttpServlet`
- Overriding `doGet()` and `doPost()`
- Request and response handling
- Servlet lifecycle (`init()`, `destroy()`)

### 2. JSP
- Scriptlets (`<% %>`)
- Expressions (`<%= %>`)
- Directives (`<%@ %>`)
- Expression Language (`${}`)
- Implicit objects

### 3. JSTL
- Core tags (`c:if`, `c:forEach`, `c:choose`)
- SQL tags (`sql:setDataSource`, `sql:query`)

### 4. Session Management
- `session.setAttribute()`
- `session.getAttribute()`
- Session invalidation

### 5. File Upload
- `@MultipartConfig` annotation
- `request.getParts()`
- Buffered file writing

### 6. Filters
- Implementing `Filter` interface
- `doFilter()` method
- Filter chain

### 7. Security
- Form-based authentication
- Security constraints
- Login/error pages

## Common Tasks

### Adding a New Servlet

1. Create class extending `HttpServlet`
2. Override `doGet()` and/or `doPost()`
3. Add mapping in `web.xml`:
   ```xml
   <servlet>
       <servlet-name>myServlet</servlet-name>
       <servlet-class>servlet.jsp.tutorial.com.MyServlet</servlet-class>
   </servlet>
   <servlet-mapping>
       <servlet-name>myServlet</servlet-name>
       <url-pattern>/myPath</url-pattern>
   </servlet-mapping>
   ```

### Adding a New JSP Page

1. Create `.jsp` file in `src/main/webapp/`
2. Include header/footer fragments
3. Set page title via session
4. Add link to navigation

### Working with Database

1. Update database URL in `name.jsp`
2. Use JSTL SQL tags for queries
3. Iterate results with `c:forEach`

## Build Commands

```bash
# Clean and build
mvn clean package

# Run tests
mvn test

# Generate WAR
mvn war:war
```

## Deployment

1. Build WAR file
2. Copy to Tomcat's `webapps/` directory
3. Start/restart Tomcat
4. Access at `http://localhost:8080/Project_ServletJspWebApp/`

## Important Notes

- **Jakarta vs Javax**: This project uses Jakarta EE 10 (jakarta.* packages)
- **Database Path**: Update `name.jsp` for your database location
- **Upload Directory**: Change `UPLOAD_DIR` in `UploadFilesServlet.java`
- **Security**: Form-based security is commented out by default

## Troubleshooting

| Issue | Solution |
|-------|----------|
| 404 on servlet | Check web.xml mapping |
| Database error | Update jdbc URL path |
| Upload fails | Verify `name="file"` attribute |
| JSTL not working | Ensure JARs in WEB-INF/lib |

## Code Style

- Use 4-space indentation
- Include JSP comments (`<%-- --%>`)
- Document servlet methods with Javadoc
- Prefer JSTL over scriptlets where possible

## Related Resources

- [Jakarta Servlet Specification](https://jakarta.ee/specifications/servlet/)
- [Jakarta Server Pages Specification](https://jakarta.ee/specifications/pages/)
- [JSTL Documentation](https://jakarta.ee/specifications/tags/)
- [Apache Tomcat Documentation](https://tomcat.apache.org/tomcat-10.1-doc/)
