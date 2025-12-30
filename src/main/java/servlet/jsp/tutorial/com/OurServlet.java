package servlet.jsp.tutorial.com;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.util.Arrays;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * OurServlet - Demonstrates basic servlet functionality
 *
 * This servlet shows:
 * - Extending HttpServlet
 * - Overriding doGet and doPost methods
 * - Writing HTML response directly
 * - Reading HTML from resource files
 * - Rendering dynamic content (lists as tables)
 *
 * Configured in web.xml with URL pattern: /ourServlet
 */
public class OurServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    /**
     * Handles HTTP GET requests
     * Demonstrates multiple ways to generate HTML response
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set response content type
        response.setContentType("text/html;charset=UTF-8");

        // Get the writer for output
        PrintWriter out = response.getWriter();

        // Method 1: Write HTML directly
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Our First Servlet</title>");
        out.println("<style>");
        out.println("  body { font-family: Arial, sans-serif; margin: 40px; }");
        out.println("  h1 { color: #333; }");
        out.println("  table { border-collapse: collapse; margin-top: 20px; }");
        out.println("  td, th { border: 1px solid #ddd; padding: 8px; text-align: left; }");
        out.println("  th { background-color: #4CAF50; color: white; }");
        out.println("  tr:nth-child(even) { background-color: #f2f2f2; }");
        out.println("  .card { background-color: gray; padding: 20px; margin: 10px 0; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");

        // Display a styled card
        out.println("<div class='card'>");
        out.println("<h1>Welcome to Our First Servlet!</h1>");
        out.println("<p>This content is generated dynamically by the servlet.</p>");
        out.println("</div>");

        // Method 2: Render a list as an HTML table
        List<String> list = Arrays.asList("One", "Two", "Three", "Four", "Five");

        out.println("<h2>Dynamic List Table</h2>");
        out.println("<table>");
        out.println("<tr><th>Index</th><th>Value</th></tr>");

        int index = 1;
        for (String item : list) {
            out.println("<tr>");
            out.println("<td>" + index + "</td>");
            out.println("<td>" + item + "</td>");
            out.println("</tr>");
            index++;
        }

        out.println("</table>");

        // Method 3: Read and display content from HTML file (if available)
        out.println("<h2>Resource File Demo</h2>");
        try {
            InputStream is = getClass().getResourceAsStream("/first.html");
            if (is != null) {
                BufferedReader reader = new BufferedReader(new InputStreamReader(is));
                String line;
                while ((line = reader.readLine()) != null) {
                    out.println(line);
                }
                reader.close();
            } else {
                out.println("<p>Note: first.html resource file not found in classpath.</p>");
            }
        } catch (Exception e) {
            out.println("<p>Error reading resource file: " + e.getMessage() + "</p>");
        }

        // Navigation links
        out.println("<h2>Navigation</h2>");
        out.println("<ul>");
        out.println("<li><a href='index.jsp'>Home Page (JSP)</a></li>");
        out.println("<li><a href='about.jsp'>About Page</a></li>");
        out.println("<li><a href='name.jsp'>Database Demo</a></li>");
        out.println("<li><a href='uploadFiles.jsp'>File Upload</a></li>");
        out.println("<li><a href='admin/dashboard.jsp'>Admin Dashboard</a></li>");
        out.println("</ul>");

        out.println("</body>");
        out.println("</html>");

        out.flush();
    }

    /**
     * Handles HTTP POST requests
     * Delegates to doGet for this demo
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // For this demo, POST is handled the same as GET
        doGet(request, response);
    }

    /**
     * Servlet initialization
     */
    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("OurServlet initialized successfully!");
    }

    /**
     * Servlet destruction
     */
    @Override
    public void destroy() {
        super.destroy();
        System.out.println("OurServlet destroyed.");
    }
}
