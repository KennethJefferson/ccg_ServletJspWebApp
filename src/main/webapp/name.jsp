<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sql" uri="jakarta.tags.sql" %>
<%--
    name.jsp - Database Query Demo

    Demonstrates:
    - JSTL SQL tags for database connectivity
    - HyperSQL DB integration
    - sql:setDataSource for connection
    - sql:query for SELECT statements
    - c:forEach for iterating results
    - jsp:useBean for JavaBeans
    - jsp:setProperty for bean properties
--%>
<%
    session.setAttribute("pageTitle", "Database Demo");
%>
<%@ include file="/fragments/header.jspf" %>

<h2>Database Query Demo</h2>

<!-- JavaBean Demo -->
<div class="card">
    <div class="card-title">JSP UseBean Demo</div>

    <%-- Create a bean in session scope --%>
    <jsp:useBean id="myBean" class="servlet.jsp.tutorial.com.Customer" scope="session"/>

    <%-- Set properties using EL values --%>
    <jsp:setProperty name="myBean" property="id" value="18"/>
    <jsp:setProperty name="myBean" property="name" value="Demo"/>
    <jsp:setProperty name="myBean" property="surname" value="User"/>

    <p>Bean created in session scope:</p>
    <table>
        <tr>
            <th>Property</th>
            <th>Value</th>
        </tr>
        <tr>
            <td>ID</td>
            <td>${myBean.id}</td>
        </tr>
        <tr>
            <td>Name</td>
            <td>${myBean.name}</td>
        </tr>
        <tr>
            <td>Surname</td>
            <td>${myBean.surname}</td>
        </tr>
        <tr>
            <td>Full Name</td>
            <td>${myBean.fullName}</td>
        </tr>
    </table>
</div>

<!-- JSTL Core Variable Demo -->
<div class="card">
    <div class="card-title">JSTL Core Variable Demo</div>

    <%-- Set a variable using c:set --%>
    <c:set var="greeting" value="Hello from JSTL!" scope="page"/>
    <c:set var="counter" value="42" scope="page"/>

    <p>Greeting: <c:out value="${greeting}"/></p>
    <p>Counter: <c:out value="${counter}"/></p>

    <%-- Conditional output --%>
    <c:if test="${counter > 40}">
        <p class="alert alert-success">Counter is greater than 40!</p>
    </c:if>

    <%-- Choose/When/Otherwise --%>
    <c:choose>
        <c:when test="${counter < 20}">
            <p>Counter is low</p>
        </c:when>
        <c:when test="${counter < 50}">
            <p>Counter is medium (${counter})</p>
        </c:when>
        <c:otherwise>
            <p>Counter is high</p>
        </c:otherwise>
    </c:choose>
</div>

<!-- Database Query Section -->
<div class="card">
    <div class="card-title">HyperSQL Database Query</div>

    <%--
        Configure HyperSQL Database Connection

        IMPORTANT: Update the URL path to match your database location!
        Example paths:
        - jdbc:hsqldb:file:D:/db/mydb (Windows)
        - jdbc:hsqldb:file:/home/user/db/mydb (Linux)
        - jdbc:hsqldb:mem:testdb (In-memory database)
    --%>
    <sql:setDataSource
        var="ds"
        driver="org.hsqldb.jdbcDriver"
        url="jdbc:hsqldb:file:D:/db/mydb"
        user="SA"
        password=""
        scope="application"/>

    <c:catch var="dbException">
        <%-- Execute query --%>
        <sql:query var="result" dataSource="${ds}">
            SELECT id, name, surname FROM PUBLIC.CUSTOMER ORDER BY id
        </sql:query>

        <c:if test="${result.rowCount > 0}">
            <p>Found <strong>${result.rowCount}</strong> customer(s) in database:</p>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Surname</th>
                </tr>
                <c:forEach var="row" items="${result.rows}">
                    <tr>
                        <td>${row.id}</td>
                        <td>${row.name}</td>
                        <td>${row.surname}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>

        <c:if test="${result.rowCount == 0}">
            <p class="alert alert-info">No customers found in database.</p>
        </c:if>
    </c:catch>

    <c:if test="${not empty dbException}">
        <div class="alert alert-error">
            <strong>Database Error:</strong>
            <p>${dbException.message}</p>
            <p><small>Make sure HyperSQL database is configured correctly and the path exists.</small></p>
        </div>

        <div class="alert alert-info">
            <strong>Setup Instructions:</strong>
            <ol>
                <li>Update the database URL in this file to match your database location</li>
                <li>Create the database using HyperSQL Database Manager</li>
                <li>Create the CUSTOMER table:
                    <pre style="background: #f4f4f4; padding: 10px; margin-top: 5px;">
CREATE TABLE customer (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    surname VARCHAR(100)
);

INSERT INTO customer VALUES (1, 'John', 'Doe');
INSERT INTO customer VALUES (2, 'Jane', 'Smith');
                    </pre>
                </li>
            </ol>
        </div>
    </c:if>
</div>

<!-- JSTL ForEach Demo -->
<div class="card">
    <div class="card-title">JSTL ForEach Demo (without database)</div>

    <%-- Create a list using scriptlet --%>
    <%
        java.util.List<String> items = java.util.Arrays.asList(
            "Apple", "Banana", "Cherry", "Date", "Elderberry"
        );
        pageContext.setAttribute("fruits", items);
    %>

    <table>
        <tr>
            <th>Index</th>
            <th>Count</th>
            <th>Fruit</th>
            <th>First?</th>
            <th>Last?</th>
        </tr>
        <c:forEach var="fruit" items="${fruits}" varStatus="status">
            <tr>
                <td>${status.index}</td>
                <td>${status.count}</td>
                <td>${fruit}</td>
                <td>${status.first ? 'Yes' : 'No'}</td>
                <td>${status.last ? 'Yes' : 'No'}</td>
            </tr>
        </c:forEach>
    </table>
</div>

<p><a href="index.jsp">&larr; Back to Home</a></p>

<%@ include file="/fragments/footer.jspf" %>
