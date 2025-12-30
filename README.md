# Project_ServletJspWebApp

A comprehensive Java web application demonstrating Servlet and JSP fundamentals including page rendering, session management, JSTL tags, database connectivity with HyperSQL, file uploads, URL filtering, and security constraints with form-based authentication.

## Features

- **Servlet Fundamentals**: HTTP request/response handling with doGet/doPost methods
- **JSP Pages**: Dynamic content rendering with scriptlets and expression language
- **JSP Fragments**: Reusable header components with dynamic titles
- **JSTL Tags**: Core and SQL tag libraries for cleaner code
- **Session Management**: User session handling and attribute storage
- **Cookie Management**: Create, read, and delete browser cookies
- **Database Connectivity**: HyperSQL database integration with JSTL SQL tags
- **JavaBeans**: Session-scoped beans with property management
- **File Upload**: Multi-file upload with size validation (5MB limit)
- **URL Filtering**: Custom filters to modify request URLs
- **Form-Based Security**: Login form authentication with security constraints

## Tech Stack

- **Java**: Jakarta EE 10
- **Servlet API**: Jakarta Servlet 6.0
- **JSP**: Jakarta Server Pages 3.1
- **JSTL**: Jakarta Standard Tag Library 3.0
- **Database**: HyperSQL DB 2.7.1
- **Server**: Apache Tomcat 10.1+
- **IDE**: Eclipse IDE for Enterprise Java Developers

## Project Structure

```
Project_ServletJspWebApp/
├── src/main/java/servlet/jsp/tutorial/com/
│   ├── OurServlet.java          # Basic servlet demonstration
│   ├── Customer.java            # JavaBean for customer data
│   ├── UploadFilesServlet.java  # File upload handling
│   └── URLFilter.java           # URL filtering
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── web.xml              # Deployment descriptor
│   │   └── lib/                 # JAR dependencies
│   ├── fragments/
│   │   └── header.jspf          # Reusable header fragment
│   ├── admin/
│   │   └── dashboard.jsp        # Admin dashboard (protected)
│   ├── index.jsp                # Home page with login form
│   ├── about.jsp                # About page with session demo
│   ├── loginLast.jsp            # Login processing page
│   ├── name.jsp                 # Database query demonstration
│   ├── uploadFiles.jsp          # File upload form
│   ├── login.jsp                # Security login page
│   └── error.jsp                # Security error page
└── pom.xml                      # Maven build configuration
```

## Prerequisites

1. **JDK 17+** installed and JAVA_HOME configured
2. **Apache Tomcat 10.1+** installed
3. **Eclipse IDE** for Enterprise Java Developers (recommended)
4. **Maven 3.8+** for dependency management

## Setup Instructions

### 1. Clone/Copy the Project

Copy the project to your Eclipse workspace or any preferred location.

### 2. Configure Database Path

Edit `src/main/webapp/name.jsp` and update the HyperSQL database path:

```jsp
<sql:setDataSource var="ds"
    driver="org.hsqldb.jdbcDriver"
    url="jdbc:hsqldb:file:D:/db/mydb"  <!-- Update this path -->
    user="SA"
    password=""
    scope="application"/>
```

### 3. Create Database (if needed)

Create the HyperSQL database with the customer table:

```sql
CREATE TABLE customer (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    surname VARCHAR(100)
);

INSERT INTO customer VALUES (1, 'John', 'Doe');
INSERT INTO customer VALUES (2, 'Jane', 'Smith');
```

### 4. Import into Eclipse

1. File → Import → Existing Maven Projects
2. Browse to project directory
3. Select pom.xml and click Finish

### 5. Add to Tomcat Server

1. Right-click project → Run As → Run on Server
2. Select Apache Tomcat 10.1
3. Click Finish

### 6. Access the Application

- Home Page: http://localhost:8080/Project_ServletJspWebApp/
- Basic Servlet: http://localhost:8080/Project_ServletJspWebApp/ourServlet
- About Page: http://localhost:8080/Project_ServletJspWebApp/about.jsp
- Upload Files: http://localhost:8080/Project_ServletJspWebApp/uploadFiles.jsp
- Admin Panel: http://localhost:8080/Project_ServletJspWebApp/admin/dashboard.jsp

## Key Concepts Demonstrated

### 1. Servlet Basics

```java
@WebServlet("/ourServlet")
public class OurServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<html><body><h1>Hello from Servlet!</h1></body></html>");
    }
}
```

### 2. JSP Scriptlets

```jsp
<%
    List<String> list = Arrays.asList("One", "Two", "Three");
    for(String item : list) {
        out.println("<tr><td>" + item + "</td></tr>");
    }
%>
```

### 3. JSTL Tags

```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:forEach var="item" items="${list}">
    <tr><td>${item}</td></tr>
</c:forEach>
```

### 4. Session Management

```jsp
<%
    session.setAttribute("address", "Another Street, Number 19");
%>
<p>Address: ${sessionScope.address}</p>
```

### 5. File Upload

```java
@WebServlet("/uploadFiles")
@MultipartConfig
public class UploadFilesServlet extends HttpServlet {
    // Handles multipart file uploads with size validation
}
```

### 6. Security Constraints

```xml
<security-constraint>
    <web-resource-collection>
        <web-resource-name>Admin Area</web-resource-name>
        <url-pattern>/admin/*</url-pattern>
    </web-resource-collection>
    <auth-constraint>
        <role-name>admin</role-name>
    </auth-constraint>
</security-constraint>
```

## File Upload Configuration

- Maximum file size: 5MB per file
- Supported: Multiple file uploads
- Upload location: D:/ drive (configurable)

## Security

The admin section is protected by form-based authentication:
- Login page: `/login.jsp`
- Error page: `/error.jsp`
- Protected URL pattern: `/admin/*`

## Dependencies

| Dependency | Version | Purpose |
|------------|---------|---------|
| jakarta.servlet-api | 6.0.0 | Servlet API |
| jakarta.servlet.jsp-api | 3.1.0 | JSP API |
| jakarta.servlet.jsp.jstl-api | 3.0.0 | JSTL API |
| jakarta.servlet.jsp.jstl | 3.0.1 | JSTL Implementation |
| hsqldb | 2.7.1 | HyperSQL Database |

## Troubleshooting

### "404 Not Found" for Servlet
- Ensure servlet is properly mapped in web.xml
- URL pattern must start with "/"

### "NullPointerException" when reading files
- Check file paths in getResourceAsStream()
- Files must be in the correct classpath location

### Database connection fails
- Verify HyperSQL JAR is in WEB-INF/lib
- Check database file path exists
- Ensure no other process has the database locked

### File upload fails
- Check that name="file" is set on input element
- Verify file size is under 5MB
- Ensure enctype="multipart/form-data" on form

## License

Educational project for learning Jakarta EE Servlet and JSP fundamentals.

## Author

Generated from course transcripts for learning purposes.
